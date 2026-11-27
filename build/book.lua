-- Pandoc-фильтр для сборки книги.
-- PRESENT: список скиллов, чьи главы есть в книге (через переменную окружения BOOK_SKILLS).

local present = {}
for s in (os.getenv('BOOK_SKILLS') or ''):gmatch('%S+') do present[s] = true end

local function tex_escape(s)
  return (s:gsub('[\\{}$&#^_%%~<>]', function(c)
    local map = {
      ['\\'] = '\\textbackslash{}', ['^'] = '\\textasciicircum{}', ['~'] = '\\textasciitilde{}',
      ['<'] = '\\textless{}', ['>'] = '\\textgreater{}',
    }
    return map[c] or ('\\' .. c)
  end))
end

-- inline-код: разрешить перенос после / и _ (не после дефиса: читается как перенос слова)
function Code(el)
  local t = tex_escape(el.text)
  t = t:sub(1, 1) .. t:sub(2):gsub('/', '/\\allowbreak{}')  -- ведущий / команды не отрывать
  t = t:gsub('\\_', '\\_\\allowbreak{}'):gsub('%-', '-\\nobreak{}')
  return pandoc.RawInline('latex', '\\texttt{' .. t .. '}')
end

function Link(el)
  local target = el.target
  if target:sub(1, 1) == '#' then
    local skill = target:sub(2)
    if present[skill] then
      local out = el.content
      out:insert(pandoc.RawInline('latex', '~(→~с.~\\pageref{ch:' .. skill .. '})'))
      return out
    end
    return el.content  -- главы еще нет в книге: просто текст
  end
  if target:match('^https?://') then
    local out = el.content
    out:insert(pandoc.Note({ pandoc.Plain({ pandoc.RawInline('latex', '\\url{' .. target .. '}') }) }))
    return out
  end
end

-- неразрывный пробел после однобуквенных предлогов/союзов и перед тире
local short = { ['в']=1, ['к']=1, ['с']=1, ['у']=1, ['о']=1, ['а']=1, ['и']=1, ['я']=1,
                ['В']=1, ['К']=1, ['С']=1, ['У']=1, ['О']=1, ['А']=1, ['И']=1, ['Я']=1 }
local nbsp = '\u{00A0}'

function Inlines(ils)
  for i = 1, #ils - 1 do
    local a, b = ils[i], ils[i + 1]
    if b and b.t == 'Space' then
      local c = ils[i + 2]
      if a.t == 'Str' and short[a.text] then
        ils[i + 1] = pandoc.Str(nbsp)
      elseif c and c.t == 'Str' and c.text:sub(1, 3) == '—' then
        ils[i + 1] = pandoc.Str(nbsp)
      end
    end
  end
  return ils
end

-- ширина колонок пропорциональна средней длине текста в них (не меньше 22%)
function Table(tbl)
  local rows = {}
  for _, r in ipairs(tbl.head.rows) do rows[#rows + 1] = r end
  for _, body in ipairs(tbl.bodies) do for _, r in ipairs(body.body) do rows[#rows + 1] = r end end
  local n, len = #tbl.colspecs, {}
  for j = 1, n do len[j] = 1 end
  for _, r in ipairs(rows) do
    for j, cell in ipairs(r.cells) do len[j] = len[j] + utf8.len(pandoc.utils.stringify(cell.contents)) end
  end
  local total = 0
  for j = 1, n do total = total + len[j] end
  local w, sum = {}, 0
  for j = 1, n do w[j] = math.max(len[j] / total, 0.22); sum = sum + w[j] end
  for j = 1, n do tbl.colspecs[j] = { tbl.colspecs[j][1], 0.98 * w[j] / sum } end
  return tbl
end

-- «Частые вопросы»: жирный вопрос и ответ в одном абзаце — вопрос отдельной строкой
function Para(el)
  local c = el.content
  if c[1] and c[1].t == 'Strong' and c[2] and c[2].t == 'SoftBreak' then
    c[2] = pandoc.LineBreak()
    c:insert(1, pandoc.RawInline('latex', '\\noindent'))
    return { pandoc.RawBlock('latex', '\\medskip'), el }
  end
end

return {
  { Inlines = Inlines, Para = Para },
  { Code = Code, Link = Link },
  { Table = Table },
}
