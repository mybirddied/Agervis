# Agervis Corrections Log

Running list of fixes made from playtest feedback, newest last. Each entry says what was wrong, what changed, and where, so it can be checked in-game.

## 1. Character creation info panel covered the name box
- Problem: the info panel was drawn at x=520 and sat on top of the name box (which runs to x=826) and the end of the "appearance..." line.
- Fix: moved the info panel to the right of the name box.
- File: `godot_game/Agervis_Local/scripts/main.gd`
- Check: open character creation; the name box and appearance line should be fully visible.

## 2. "beard" facial hair option did nothing
- Problem: the creation list offers "beard", but `draw_character_facial_hair` only had cases for "short beard" and "full beard", so nothing was drawn.
- Fix: the "full beard" case now also matches "beard".
- File: `godot_game/Agervis_Local/scripts/main.gd` (`draw_character_facial_hair`)
- Check: pick "beard" in character creation; a full beard should appear.

## 3. Bun hairstyle had a huge gap
- Problem: the bun was drawn at x = 0.72 * head width, y = -62, which put it on the far side of the head instead of on the crown, leaving a gap from the hair cap.
- Fix: the bun is now centered at x = 0.35 * head width and y = -47 - head height, so it sits on the crown and overlaps the cap. All five bun draw calls use the same position, so highlights stay aligned with the bun.
- File: `godot_game/Agervis_Local/scripts/main.gd` (`draw_character_hair`, case "bun")
- Check: pick "bun" in character creation and also look at Ms. Vale; try a long face and a narrow face. The bun should touch the head with no gap.

## 4. Projector shadow cut off too early on the right
- Problem: when the player stands behind the projector, the shadow on the screen faded out starting at a hardcoded x=680 and was fully gone by x=741, but the screen extends to about x=868. The shadow vanished well before reaching the right side of the screen.
- Fix: the fade now starts 30px before the screen's right edge and finishes 20px past it, based on the screen rectangle instead of fixed numbers.
- File: `godot_game/Agervis_Local/scripts/main.gd` (`draw_orientation_classroom_decorations`, `fade_start_x` / `fade_distance`)
- Check: in the tutorial orientation classroom, stand behind the projector and walk right; the shadow should keep following you across the screen and only fade near the screen's right edge.
- Not changed: the shadow position formula (`x_multiplier`) and the light beam width, so if the shadow still feels off-center, those are next.

## 5. Wall board drawn behind a door in the school hallways
- Problem: `draw_school_hallway_base` drew a dark "TODAY" slate board at x=370 in every school room. In Tutorial - East Classroom Hall the Endurance door sits at about x=370-482, so the board showed through and stuck out behind it like a bulletin board.
- Fix: the board is now skipped whenever it would overlap a door in the current room.
- File: `godot_game/Agervis_Local/scripts/main.gd` (`draw_school_hallway_base`)
- Check: open Tutorial - East Classroom Hall (`hall_a`); no board should show behind the Intelligence or Endurance doors. Also look at the other hall rooms and classrooms. The board still appears where no door covers it.
- Not changed: the real bulletin board at x=880 in `room_objects.gd`, and the locker fixture at x=880, which sits close to the door at x=870. If something still looks stacked on the right side, that is next.

## 6. Exit sign in the West Classroom Hall was green and overlapped the Medicine door
- Problem: in Tutorial - West Classroom Hall (`hall_b`) the EXIT sign was green and drawn at x=970, so it sat on top of the Medicine door instead of in clear wall space.
- Fix: the sign is now red (dark red fill, lighter red border, pale text and arrow). It moved right to x=1058 and was narrowed from 85 to 58 so it fits between the Medicine door and the menu button.
- File: `godot_game/Agervis_Local/scripts/main.gd` (`draw_build10_room_content`, case `hall_b`)
- Check: open West Classroom Hall; the red EXIT sign should sit right of the Medicine door without touching the door, the menu button or the clock.
- Not changed: other green EXIT signs, such as the one near line 34249 and the `exit_sign` fixture in `room_objects.gd`, which are in different rooms. Tell me if those should be red too.

## 7. Career Wing: green arrow over the service exit door when the player reaches the right limit
- Request: in Tutorial - Career Wing, walking as far right as the player can go should flash a green arrow above the "Tutorial Service Exit / Ditch Route" sign, like the arrow over NPCs' heads.
- Fix: added `draw_career_wing_exit_prompt_arrow`, called right after `draw_objective_guidance_arrow` in the room drawing code. When the player is at x 940 or more in the tutorial `career_wing` room (the right limit is 965), it draws the same flashing green arrow used for NPCs and doors above the service exit door. If that door can't be found by name, it uses the right-most door in the room.
- File: `godot_game/Agervis_Local/scripts/main.gd` (`draw_career_wing_exit_prompt_arrow`)
- Check: open Tutorial - Career Wing and walk all the way right. A flashing green arrow should appear above the service exit door, and disappear when you walk back left.
- Not changed: the arrow appears in the tutorial Career Wing only, not in the regular school version of the room. The 940 trigger point is easy to change if it feels too early or late.
