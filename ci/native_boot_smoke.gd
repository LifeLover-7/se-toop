extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var packed := load("res://main.tscn") as PackedScene
	if packed == null:
		push_error("Could not load the native game scene")
		quit(1)
		return

	var game := packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame

	if game.menu_tab_buttons.size() != 3:
		push_error("The native main menu must mirror the HTML game's three tabs")
		quit(1)
		return
	if game.surface_cycle_button == null or game.ball_style_button == null \
			or game.start_game_button == null or game.cup_open_button == null:
		push_error("The native game setup controls did not initialize")
		quit(1)
		return
	if game.table_surface_texture == null or game.table_surface_texture.texture == null:
		push_error("The native arena must load the HTML artwork textures")
		quit(1)
		return
	game._set_menu_tab(1)
	if not game.surface_cycle_button.visible or not game.ball_style_button.visible \
			or game.cup_open_button.visible:
		push_error("Arena settings page controls are not grouped like the HTML menu")
		quit(1)
		return
	game._set_menu_tab(2)
	if not game.progress_label.visible or not game.achievement_scroll.visible \
			or game.surface_cycle_button.visible:
		push_error("Progress page controls are not grouped like the HTML menu")
		quit(1)
		return
	if game.achievement_label.text.split("🎁").size() - 1 != 43:
		push_error("The native progress page must expose all 43 HTML achievements and rewards")
		quit(1)
		return
	game._set_menu_tab(0)
	game._open_mode_dialog("quick")
	if not game.mode_overlay.visible or game.mode_moves_label.visible \
			or not game.mode_ai_button.visible:
		push_error("Quick-mode dialog must offer opponent choice without exposing custom rules")
		quit(1)
		return
	game._close_mode_dialog()
	game._open_mode_dialog("custom")
	if not game.mode_moves_label.visible or not game.mode_score_label.visible:
		push_error("Custom-mode dialog must expose the move and score steppers")
		quit(1)
		return
	game._close_mode_dialog()
	game._open_cup_page()
	if game.selected_menu_page != 3 or not game.tournament_start_button.visible:
		push_error("Cup setup must open from the game page without an extra navigation tab")
		quit(1)
		return
	game._set_menu_tab(0)
	game._cycle_ball_style()
	if game.selected_ball_style != 1 or not game.ball_classic_sprites[0].visible:
		push_error("Classic ball appearance could not be selected")
		quit(1)
		return
	game._cycle_ball_style()
	if game.selected_ball_style != 2 or not game.ball_neon_layers[0].visible:
		push_error("Neon ball appearance could not be selected")
		quit(1)
		return
	game._cycle_ball_style()
	if game.selected_ball_style != 0 or not game.ball_paper_layers[0].visible:
		push_error("Crumpled-paper ball appearance could not be restored")
		quit(1)
		return

	print("Native boot smoke test passed: HTML-aligned menu, arena art, and ball styles initialized.")
	quit(0)
