local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local d = ls.dynamic_node
local sn = ls.snippet_node
local rep = require("luasnip.extras").rep

-- Хелпер для аналога ${VISUAL} в UltiSnips
local function visual(_, parent, _, default_text)
	local selected = parent.snippet.env.LS_SELECT_RAW
	if #selected > 0 then
		return sn(nil, { i(1, selected) })
	else
		return sn(nil, { i(1, default_text or "") })
	end
end

return {
	-- snippet << "<tag>...</tag>" i
	s({ trig = "<<", dscr = "<tag>...</tag>", wordTrig = false }, {
		t("<"),
		i(1),
		i(2),
		t({ ">", "\t" }),
		d(3, visual, {}, { user_args = { "" } }),
		t({ "", "</" }),
		rep(1),
		t(">"),
	}),

	-- snippet < "<tag />" i
	s({ trig = "<", dscr = "<tag />", wordTrig = false }, {
		t("<"),
		d(1, visual, {}, { user_args = { "" } }),
        i(2),
		t("/>"),
		i(0),
	}),
}
