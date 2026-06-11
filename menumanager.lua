
-- Hooks:Add("LocalizationManagerPostInit", "SkillLines.LocalizationManagerPostInit", function()
-- 	LocalizationManager:add_localized_strings({
-- 		menu_skill_line_warn_message = "You have to reset all skills on the main skill trees.",
-- 		menu_skill_lines = "Skill Lines",
-- 		menu_insider_skill_line = "Insider",
-- 		menu_control_skill_line = "Hostage Expert",
-- 		menu_medic_skill_line = "Medic",
-- 		menu_pistol_expert_skill_line = "Pistol Expert",
-- 		menu_rifle_expert_skill_line = "Rifleman",
-- 		menu_shotgun_expert_skill_line = "Shotgunner",
-- 		menu_ammo_expert_skill_line = "Supplier",
-- 		menu_armorer_skill_line = "Armorer",
-- 		menu_discipline_skill_line = "Martial Artist",
-- 		menu_hardware_expert_skill_line = "Hardware Specialist",
-- 		menu_trip_mine_expert_skill_line = "Explosive Specialist",
-- 		menu_sentry_expert_skill_line = "Sentry Expert",
-- 		menu_burglar_skill_line = "Burglar",
-- 		menu_hitman_skill_line = "Killer",
-- 	})
-- end)

-- local type_text = type(value)
-- local value_text = tostring(value)
-- local color = Color.white
-- if type(value) == "" then
-- 	type_text = tostring(tbl[name]) .. " = {" .. table.size(tbl[name]) .. "}"
-- 	value_text = tostring(build_table(value))
-- 	color = Color("")
-- 	if table.size(value) > 10 then
-- 		medium_font_size = math.ceil(medium_font_size / (1 + table.size(value) * 0.01))
-- 	end
-- elseif type(value) == "" then
-- 	color = Color("4F6CFF")
-- elseif type(value) == "string" then
-- 	value_text = [["]] .. tostring(value) .. [["]]
-- 	color

-- elseif type(value) == "userdata" then
-- 	type_text = type(value) .. ": " .. value_text
-- end

local tweak_font_size = tweak_data.menu.pd2_small_font_size
local padding = 10
local color_of_value = {
	boolean = Color("4F6CFF"),
	number = Color("56CCD1"),
	string = Color("CD7272"),
	table = Color("9E9D2E"),
}

local function get_tweak_table(tbl)
	local tweak_table = tweak_data
	
	for _, tweak in pairs(tbl or {}) do
		tweak_table = tweak_table[tweak]
	end

	return tweak_table
end

local function type_format(val)
	if type(val) == "number" then
		return "[" .. tostring(val) .. "]"
	else
		return "." .. tostring(val)
	end
end

local function make_fine_text(text)
	local x, y, w, h = text:text_rect()

	if text:wrap() == true then
		text:set_h(h)
	else
		text:set_size(w, h)
	end

	text:set_position(math.round(text:x()), math.round(text:y()))
end

local function create_bg(panel, alpha, remove_box)
	panel:rect({
		alpha = alpha or 0.5,
		layer = -2,
		color = Color.black
	})

	local blur = panel:bitmap({
		layer = -1,
		texture = "guis/textures/test_blur_df",
		render_template = "VertexColorTexturedBlur3D",
		w = panel:panel():w(),
		h = panel:panel():h()
	})

	local function func(o)
		local start_blur = 0

		over(0.6, function (p)
			o:set_alpha(math.lerp(start_blur, 1, p))
		end)
	end

	blur:animate(func)

	if not remove_box then
		BoxGuiObject:new(panel, {
			sides = {
				1,
				1,
				1,
				1
			}
		})
	end
end

local function format_hsv(h, s, v, a)
	return string.format("Hue: %s\nSaturation: %s\nValue: %s\nAlpha: %s", math.round(h, 0.01), math.round(s, 0.01), math.round(v, 0.01), math.round(a, 0.01))
end

local function create_color_panel(panel, value, size, bottom)
	local rect_panel = panel:panel({
		name = "color_panel",
		y = padding * 2,
		w = 100 * (size or 1),
		h = 100 * (size or 1),
	})
	rect_panel:set_right(panel:w() - 20)

	if bottom then
		rect_panel:set_bottom(panel:h() - padding * 2)
	end
	
	rect_panel:rect({
		name = "color",
		color = value,
		blend_mode = "normal"
	})
	BoxGuiObject:new(rect_panel, {sides = {1, 1, 1, 1}})
	
	local h, s, v = rgb_to_hsv(value.r, value.g, value.b)
	local hsv = panel:text({
		name = "hsv",
		font_size = (tweak_data.menu.pd2_medium_font_size / 1.5) * (size or 1),
		font = tweak_data.menu.pd2_medium_font,
		layer = 10,
		blend_mode = "add",
		text = format_hsv(h, s, v, value.alpha),
		align = "right",
	})
	make_fine_text(hsv)
	hsv:set_righttop(rect_panel:left() - 10, rect_panel:top() + padding)
end

if type(MenuGuiItem) == "nil" then
	dofile(ModPath .. "menuitemgenerics.lua")
end

TweakDataButton = TweakDataButton or class(MenuGuiItem)

function TweakDataButton:init(parent, param)
	self._color = tweak_data.screen_colors.button_stage_3
	self._selected_color = tweak_data.screen_colors.button_stage_2
	self._panel = parent:panel({
		layer = 1000,
		w = parent:w(),
		h = parent:h()
	})

	local text = nil
	self._params = param
	if param.button_type == "tweak_button" then
		local value_text = type(param.value)
		if value_text == "table" then
			value_text = value_text .. " = { " .. table.size(param.value) .. " }"
		elseif value_text == "userdata" then
			local userdata_text = tostring(param.value)
			local char = string.sub(userdata_text, 0, 1)
			value_text = string.sub(userdata_text, 0, char == "C" and 5 or 6)
		end
		self._type = self._panel:text({
			x = -padding,
			vertical = "center",
			align = "right",
			text = value_text,
			font_size = tweak_font_size,
			font = tweak_data.menu.pd2_medium_font,
			color = value_text == "Color" and param.value or color_of_value[type(param.value)] or Color.white,
			alpha = 0.75,
		})
		self._text = self._panel:text({
			x = padding,
			vertical = "center",
			align = "left",
			text = tostring(param.tweak),
			font_size = tweak_data.menu.pd2_medium_font_size,
			font = tweak_data.menu.pd2_medium_font
		})
	elseif param.button_type == "editor_tab_button" then
		self._panel:set_size(100, 30)
		self._panel:set_x(param.x or 0)
		self._panel:set_y(param.y or 0)
		self._box = BoxGuiObject:new(self._panel, {
			sides = param.sides,
			color = Color.white:with_alpha(0.5)
		})
		self._text = self._panel:text({
			text = param.text,
			font_size = tweak_data.menu.pd2_medium_font_size,
			font = tweak_data.menu.pd2_medium_font,
			color = self._color
		})
		make_fine_text(self._text)
		self._text:set_center(self._panel:w() / 2, self._panel:h() / 2)
		self._active = self._panel:rect({
			visible = false,
			blend_mode = "add",
			alpha = 0.2,
			valign = "scale",
			halign = "scale",
			layer = 10,
			color = self._selected_color
		})
	elseif param.button_type == "editor_tab_slider" then
		self._value = param.value
		self._max_value = param.max
		self._panel:set_size(parent:w() - padding, 20)
		self._panel:set_x(param.x or 0)
		self._panel:set_y(param.y or 0)
		self._text = self._panel:text({
			text = param.text,
			font_size = tweak_data.menu.pd2_medium_font_size,
			font = tweak_data.menu.pd2_medium_font,
			color = self._color
		})
		make_fine_text(self._text)
		self._text:set_center(self._panel:w() / 2, self._panel:h() / 2)
		self._slider = self._panel:rect({
			w = self._panel:w() * (param.value / self._max_value),
			blend_mode = "add",
			valign = "scale",
			halign = "scale",
			layer = 10,
			color = self._color
		})
	end

	self._highlight = self._panel:rect({
		blend_mode = "add",
		alpha = 0.2,
		valign = "scale",
		halign = "scale",
		layer = 10,
		color = self._color
	})
	self:refresh()
end

function TweakDataButton:refresh()
	self._highlight:set_visible(self:is_selected())
	self._highlight:set_color(self:is_selected() and self._selected_color or self._color)
end

function TweakDataButton:active_tab(active)
	self._text:set_color(active and Color.white or self._color)
	self._box:set_color(active and Color.white or Color.white:with_alpha(0.5))
	self._active:set_visible(active)
end

function TweakDataButton:editor_button_pressed(active)
	if self._params.button_type == "editor_tab_slider" then
		self._slider_is_active = true
	else
		self._active:set_visible(active)
	end
end

-- function TweakDataButton:apply_button_pressed(active)
-- 	TweakDataBrowser:get_tweak_table() = active
-- end

function TweakDataButton:panel()
	return self._panel
end

function TweakDataButton:inside(x, y)
	return self._panel:inside(x, y)
end

function TweakDataButton:callback()
	return self._callback
end

function TweakDataButton:set_callback(clbk)
	self._callback = clbk
end

function TweakDataButton:set_button(btn)
	self._btn = btn
end

function TweakDataButton:update(t, dt)
end

ValueEditorPanel = ValueEditorPanel or class(MenuGuiItem)
function ValueEditorPanel:init(parent, value, active, tweak)
	managers.menu:active_menu().logic:selected_node():parameters().block_back = true
	
	self._tweak = tweak
	self._value = value
	self._parent = parent
	self._panel = parent:panel({
		layer = 1010,
		w = 500,
		h = parent:h() / 2.5
	})
	self._panel:set_center(parent:w() / 2, parent:h() / 2)

	self._tabs = {
		boolean = TweakDataButton:new(self._panel, {button_type = "editor_tab_button", text = "Boolean", sides = {2, 2, 2, 0}}),
		string = TweakDataButton:new(self._panel, {button_type = "editor_tab_button", text = "String", sides = {2, 2, 2, 0}, x = 100}),
		number = TweakDataButton:new(self._panel, {button_type = "editor_tab_button", text = "Number", sides = {2, 2, 2, 0}, x = 200}),
		Color = TweakDataButton:new(self._panel, {button_type = "editor_tab_button", text = "Color", sides = {2, 2, 2, 0}, x = 300}),
		Vector = TweakDataButton:new(self._panel, {button_type = "editor_tab_button", text = "Vector", sides = {2, 2, 2, 0}, x = 400})
	}

	create_bg(self._panel, 0.85)

	local editor_tool_h = 30
	self._editor_tool = self._panel:panel({
		h = self._panel:h() - editor_tool_h
	})
	self._editor_tool:set_top(editor_tool_h)

	if self._tabs[active] then
		self:create_editor_tool(active)
	end
end

function ValueEditorPanel:create_editor_tool(active_tab)
	if alive(self._editor_tool) then
		self._editor_tool:clear()
	end

	for id, tab in pairs(self._tabs) do
		tab:active_tab(id == active_tab)
	end

	self._buttons = {}
	if active_tab == "boolean" then
		self._buttons.boolean_true = TweakDataButton:new(self._editor_tool, {button_type = "editor_tab_button", text = "true", sides = {0, 0, 0, 0}, y = 10, x = 5})
		self._buttons.boolean_false = TweakDataButton:new(self._editor_tool, {button_type = "editor_tab_button", text = "false", sides = {0, 0, 0, 0}, y = 10, x = 105})
	elseif active_tab == "Color" then
		local h, s, v = rgb_to_hsv(self._value.red, self._value.green, self._value.blue)
		self._buttons.hue_slider = TweakDataButton:new(self._editor_tool, {button_type = "editor_tab_slider", max = 360, value = h, text = tostring(h), y = 10, x = 5})
		self._buttons.saturation_slider = TweakDataButton:new(self._editor_tool, {button_type = "editor_tab_slider", max = 1, value = s, text = tostring(s), y = 32, x = 5})
		self._buttons.value_slider = TweakDataButton:new(self._editor_tool, {button_type = "editor_tab_slider", max = 1, value = v, text = tostring(v), y = 54, x = 5})
		self._buttons.alpha_slider = TweakDataButton:new(self._editor_tool, {button_type = "editor_tab_slider", max = 1, value = self._value.alpha, text = tostring(self._value.alpha), y = 76, x = 5})
		create_color_panel(self._editor_tool, self._value, 0.8, true)
	end

	self._buttons.apply = TweakDataButton:new(self._editor_tool, {apply_button = true, button_type = "editor_tab_button", text = "Apply", sides = {2, 2, 2, 2}, y = 165, x = 5})
end

function ValueEditorPanel:close()
	if alive(self._panel) then
		self._parent:remove(self._panel)
	end
end

function ValueEditorPanel:mouse_moved(o, x, y)
	local used, pointer = nil
	self._selected_item = nil

	for id, btn in pairs(self._tabs) do
		btn:set_selected(btn:inside(x, y) and not used)

		if btn:is_selected() then
			self._selected_item = btn
			pointer = "link"
			used = true
		end
	end

	for id, btn in pairs(self._buttons) do
		if btn._slider_is_active then
			local world_x, _ = btn._panel:world_position()
			local value = math.min(btn._panel:w(), math.max(0, x - world_x))
			btn._value = btn._max_value * (value / btn._panel:w())
			btn._slider:set_w(value)
			btn._text:set_text(tostring(btn._value))
			make_fine_text(btn._text)
			btn._text:set_center_x(btn._panel:w() / 2)
			local r, g, b = CoreMath.hsv_to_rgb(self._buttons.hue_slider._value, self._buttons.saturation_slider._value, self._buttons.value_slider._value)
			self._editor_tool:child("color_panel"):child("color"):set_color(Color(self._buttons.alpha_slider._value, r, g, b))
			self._editor_tool:child("hsv"):set_text(format_hsv(self._buttons.hue_slider._value, self._buttons.saturation_slider._value, self._buttons.value_slider._value, self._buttons.alpha_slider._value))
			self._value = Color(self._buttons.alpha_slider._value, r, g, b)
		end

		btn:set_selected(btn:inside(x, y) and not used)

		if btn:is_selected() then
			self._selected_item = btn
			pointer = "link"
			used = true
		end
	end

	return used, pointer
end

function ValueEditorPanel:mouse_pressed(o, button, x, y)
	for name, btn in pairs(self._buttons) do
		if btn:is_selected() then
			if btn._params.apply_button then
				PrintTable(self._value)
				
				-- self._tweak = self._value
				-- tweak_data.screen_color_yellow_noselected = self._value
				-- PrintTable(self._value)
				local tweak_table = tweak_data
				
				for _, tweak in pairs(self._tweak) do
					tweak_table = tweak_table[tweak]
				end
				
				PrintTable(tweak_table)
				tweak_table = self._value
			else
				btn:editor_button_pressed(name)
			end
		end
	end

	for name, btn in pairs(self._tabs) do
		if btn:is_selected() then
			self:create_editor_tool(name)
		end
	end

	return true
end

function ValueEditorPanel:mouse_released(o, button, x, y)
	for name, btn in pairs(self._buttons) do
		if btn._slider_is_active then
			btn._slider_is_active = nil
		end
	end

	return true
end

TweakDataBrowser = TweakDataBrowser or class(MenuGuiComponentGeneric)
function TweakDataBrowser:init(ws, fullscreen_ws, node)
	self._ws = ws
	self._fullscreen_ws = fullscreen_ws
	self._init_layer = self._ws:panel():layer()
	self._buttons = {}
	self:_setup()
end

function TweakDataBrowser:close()
	if alive(self._panel) then
		self._ws:panel():remove(self._panel)
	end

	if alive(self._text_header) then
		self._ws:panel():remove(self._text_header)
	end

	if alive(self._tweak_path) then
		self._ws:panel():remove(self._tweak_path)
	end
end

function TweakDataBrowser:_setup()
	local parent = self._ws:panel()

	if alive(self._panel) then
		parent:remove(self._panel)
	end

	self._panel = self._ws:panel():panel({
		layer = 51
	})

	self._panel:set_h(580)
	self._panel:set_center_x(parent:center_x())
	self._panel:set_center_y(parent:center_y())

	self._text_header = self._ws:panel():text({
		vertical = "top",
		align = "left",
		layer = 51,
		text = "TweakData Browser",
		font_size = tweak_data.menu.pd2_large_font_size,
		font = tweak_data.menu.pd2_large_font,
		color = tweak_data.screen_colors.text
	})

	local x, y, w, h = self._text_header:text_rect()

	self._text_header:set_size(self._panel:w(), h)
	self._text_header:set_left(self._panel:left())
	self._text_header:set_bottom(self._panel:top())

	self._tweak_path = self._ws:panel():text({
		vertical = "top",
		align = "right",
		layer = 51,
		text = "",
		font_size = tweak_data.menu.pd2_small_font_size,
		font = tweak_data.menu.pd2_medium_font,
		color = tweak_data.screen_colors.text
	})

	self._tweak_table = {}
	self:_create_list_panel()
	self:_create_info_panel()
end

function TweakDataBrowser:mouse_wheel_up(x, y)
	local function scroll_up(scroll)
		if self[scroll] then
			return self[scroll]:scroll(x, y, 1)
		end
	end
	scroll_up("_list_scroll")
	scroll_up("_info_scroll")
end

function TweakDataBrowser:mouse_wheel_down(x, y)
	local function scroll_down(scroll)
		if self[scroll] then
			return self[scroll]:scroll(x, y, -1)
		end
	end
	scroll_down("_list_scroll")
	scroll_down("_info_scroll")
end

function TweakDataBrowser:confirm_pressed()
	if self._selected_item and self._selected_item:callback() then
		self._selected_item:callback()()
	end
end

local function build_table(tbl)
	local text = ""
	local i = 0
	for tweak_name, _ in pairs(tbl) do
		i = i + 1
		text = text .. tostring(tweak_name) .. "\n"
	end

	return text
end

function TweakDataBrowser:update_info_list(id, tweak, value)
	if self._info_updated == id then
		return
	end
	self._info_updated = id
	self._info_scroll:canvas():clear()
	self._info_scroll:update_canvas_size()

	local path = "tweak_data"
	if #self._tweak_table ~= 0 then
		for i = 1, #self._tweak_table do
			path = path .. type_format(self._tweak_table[i])
		end
	end
	
	path = path .. type_format(tweak)

	self._tweak_path:set_text(path)
	make_fine_text(self._tweak_path)
	self._tweak_path:set_right(self._ws:panel():w())

	local value_text = tostring(value)

	if type(value) == "table" then
		value_text = build_table(value)
	end
	
	if type(value) == "userdata" and value_text:find("Color") then
		create_color_panel(self._info_scroll:canvas(), value)
	else
		local tweak_info = self._info_scroll:canvas():text({
			word_wrap = true,
			wrap = true,
			x = -padding * 3,
			y = padding,
			vertical = "top",
			align = "right",
			text = value_text,
			layer = 3,
			font = tweak_data.menu.pd2_medium_font,
			font_size = tweak_data.menu.pd2_medium_font_size,
			color = color_of_value[type(value)] or Color.white,
		})
		make_fine_text(tweak_info)
	end

	self._info_scroll:update_canvas_size()
end

function TweakDataBrowser:mouse_moved(o, x, y)
	if not managers.menu:is_pc_controller() then
		return
	end

	local used, pointer = nil
	self._selected_item = nil

	if self._editor_panel then
		return self._editor_panel:mouse_moved(o, x, y)
	end

	local function scroll_move_mouse(scroll)
		if self[scroll] then
			self[scroll]._over_scroll_bar = self[scroll]._scroll_bar:visible() and self[scroll]._scroll_bar:inside(x, y)
			self[scroll]._over_arrow_up = alive(self[scroll]:panel():child("scroll_up_indicator_arrow")) and self[scroll]:panel():child("scroll_up_indicator_arrow"):inside(x, y)
			self[scroll]._over_arrow_down = alive(self[scroll]:panel():child("scroll_down_indicator_arrow")) and self[scroll]:panel():child("scroll_down_indicator_arrow"):inside(x, y)
			self[scroll]._current_y = self[scroll]._current_y or y

			if self[scroll]:panel():inside(x, y) then
				used, pointer = self[scroll]:mouse_moved(nil, x, y)
			end
		end
	end

	scroll_move_mouse("_info_scroll")
	scroll_move_mouse("_list_scroll")

	for id, btn in pairs(self._buttons) do
		btn:set_selected(btn:inside(x, y) and not used)

		if btn:is_selected() then
			self:update_info_list(id, btn._tweak, btn._value)

			self._selected_item = btn
			pointer = "link"
			used = true
		end
	end

	return used, pointer
end

function TweakDataBrowser:mouse_pressed(o, button, x, y)
	if self._editor_panel then
		self._editor_panel:mouse_pressed(o, button, x, y)
	end

	local function scroll_mouse_pressed(scroll)
		if self[scroll] then
			if self[scroll]._over_scroll_bar then
				self[scroll]._grabbed_scroll_bar = true
				self[scroll]._current_y = y
				
				return true
			elseif self[scroll]._over_arrow_up then
				self[scroll]._pressing_arrow_up = true
				return true
			elseif self[scroll]._over_arrow_down then
				self[scroll]._pressing_arrow_down = true
				return true
			end
		end
	end

	scroll_mouse_pressed("_list_scroll")
	scroll_mouse_pressed("_info_scroll")

	for _, btn in pairs(self._buttons) do
		if btn:is_selected() and btn:callback() then
			btn:callback()()

			return true
		end
	end
end

function TweakDataBrowser:mouse_released(o, button, x, y)
	if self._editor_panel then
		self._editor_panel:mouse_released(o, button, x, y)
	end

	local function scroll_mouse_released(scroll)
		if self[scroll] then
			self[scroll]._grabbed_scroll_bar = false
			self[scroll]._pressing_arrow_down = false
			self[scroll]._pressing_arrow_up = false
		end
	end

	scroll_mouse_released("_list_scroll")
	scroll_mouse_released("_info_scroll")
end

function TweakDataBrowser:_close()
	managers.menu:close_menu("menu_main")
	managers.menu:open_menu("menu_main")
end


function TweakDataBrowser:add_key_press(k, func, requirement)
	if type(requirement) ~= "nil" and not requirement then
	else
		if not self[k .. "_pressed"] and Input:keyboard():down(Idstring(k)) then
			func()
			self[k .. "_pressed"] = true
		elseif self[k .. "_pressed"] and not Input:keyboard():down(Idstring(k)) then
			self[k .. "_pressed"] = nil
		end
	end
end

function TweakDataBrowser:update(t, dt)
	self:add_key_press("esc", function()
		if self._editor_panel then
			self._editor_panel:close()
			self._editor_panel = nil
			managers.menu:active_menu().logic:selected_node():parameters().block_back = table.size(self._tweak_table) ~= 0
		else
			table.remove(self._tweak_table, table.size(self._tweak_table))
			self:_create_list_panel()
		end
	end, self._editor_panel or table.size(self._tweak_table) ~= 0)

	local cx, cy = managers.menu_component:get_right_controller_axis()

	if cy ~= 0 and self._list_scroll then
		self._list_scroll:perform_scroll(math.abs(cy * 500 * dt), math.sign(cy))
	end

	if cy ~= 0 and self._info_scroll then
		self._info_scroll:perform_scroll(math.abs(cy * 500 * dt), math.sign(cy))
	end

	for _, btn in pairs(self._buttons) do
		btn:update(t, dt)
	end
end

function TweakDataBrowser:_create_list_panel()
	self._warn = ws:panel():panel({
		layer = 51,
		x = padding,
		y = padding,
		w = 500,
		h = 50,
	})
	create_bg(self._warn, 0.75)
	self._warn:set_center(ws:panel():center_x(), ws:panel():center_y())
		
	local message = self._warn:text({
		text = managers.localization:text("menu_skill_line_warn_message"),
		font_size = tweak_data.menu.pd2_large_font_size / 2,
		font = tweak_data.menu.pd2_large_font,
		color = tweak_data.screen_colors.text
	})
	make_fine_text(message)
	message:set_center(self._warn:w() / 2, self._warn:h() / 2)
end

function TweakDataBrowser:_create_list_panel()
	managers.menu:active_menu().logic:selected_node():parameters().block_back = table.size(self._tweak_table) ~= 0

	self._buttons = {}
	if self._list_panel then
		self._list_panel:clear()
	end

	self._list_panel = self._panel:panel({
		x = padding,
		y = padding,
		w = self._panel:w() / 2,
		h = self._panel:h() - padding
	})

	self._list_scroll = ScrollablePanel:new(self._list_panel, "list_panel_scroll", {
		force_scroll_indicators = true,
		padding = 0
	})

	local count = 0
	local line_h = tweak_font_size + padding
	for tweak, value in pairs(get_tweak_table(self._tweak_table)) do
		local tweak_btn_panel = self._list_scroll:canvas():panel({
			x = padding,
			y = padding + (line_h + 10) * count - padding,
			w = self._list_panel:w() - 30,
			h = line_h
		})
		create_bg(tweak_btn_panel, 0.8, true)

		local tweak_btn = TweakDataButton:new(tweak_btn_panel, {button_type = "tweak_button", tweak = tweak, value = value})
		tweak_btn:set_callback(function()
			if type(value) == "table" and table.size(value) ~= 0 then
				table.insert(self._tweak_table, tweak)
				self:_create_list_panel()
			else
				if not self._editor_panel then
					local active_tab = type(value)
					if active_tab == "userdata" then
						local char = string.sub(tostring(value), 0, 1)
						active_tab = string.sub(tostring(value), 0, char == "C" and 5 or 6)
					end
					local current_tweak_data = deep_clone(self._tweak_table) or {}
					table.insert(current_tweak_data, tweak)
					self._editor_panel = ValueEditorPanel:new(self._panel, value, active_tab, current_tweak_data)
				end
			end
		end)
		tweak_btn._tweak = tweak
		tweak_btn._value = value
		count = count + 1

		self._buttons[count] = tweak_btn
	end

	self._list_scroll:set_canvas_size(nil, (line_h + padding) * count)
end

function TweakDataBrowser:_create_info_panel()
	if self._info_panel then
		self._info_panel:clear()
	end

	self._info_panel = self._panel:panel({
		x = padding,
		y = padding,
		w = self._panel:w() / 2.1,
		h = self._panel:h() - padding
	})
	self._info_panel:set_left(self._list_panel:right() + padding)
	create_bg(self._info_panel)

	self._info_scroll = ScrollablePanel:new(self._info_panel, "info_panel_scroll", {
		force_scroll_indicators = true,
		padding = 0
	})
end

Hooks:Add("CoreMenuData.LoadDataMenu", "TweakDataBrowser.CoreMenuData.LoadDataMenu", function(menu_id, menu)
	if menu_id == "start_menu" then
		local new_node = {
			_meta = "node",
			name = "tweakdata_browser",
			menu_components = "open_tweakdata_browser",
			back_callback = "save_progress",
			no_item_parent = true,
			no_menu_wrapper = true,
			scene_state = menu_id == "start_menu" and "blackmarket_item" or nil,
			{
				_meta = "default_item",
				name = "back"
			}
		}
		table.insert(menu, new_node)
	end
end)

Hooks:Add("MenuManagerBuildCustomMenus", "TweakDataBrowser_populate_categories", function(menu_manager, nodes)
	MenuHelper:AddMenuItem(nodes.main, "tweakdata_browser", "menu_tweakdata_browser", "", "divider_test2", "after")
	MenuHelper:AddMenuItem(nodes.lobby, "tweakdata_browser", "menu_tweakdata_browser", "", "edit_game_settings", "after")
end)

MenuHelper:AddComponent("open_tweakdata_browser", TweakDataBrowser)