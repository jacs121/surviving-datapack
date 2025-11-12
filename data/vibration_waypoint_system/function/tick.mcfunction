scoreboard players add @a survivingDatapack.vibrationWaypointSystem.vibrationPointer.beatTimer 1
scoreboard players set @a[scores={survivingDatapack.vibrationWaypointSystem.vibrationPointer.beatTimer=20}] \
    survivingDatapack.vibrationWaypointSystem.vibrationPointer.beatTimer 0

execute as @a unless items entity @s weapon recovery_compass[enchantments={"vibration_waypoint_system:waypoint/decoder":1}] run scoreboard players set @a survivingDatapack.vibrationWaypointSystem.vibrationPointer.beatTimer -1
execute as @a[scores={survivingDatapack.vibrationWaypointSystem.vibrationPointer.beatTimer=0}] at @s positioned as @n[type=#vibration_waypoint_system:item_frames, predicate=vibration_waypoint_system:detector_level] run \
    function vibration_waypoint_system:calc_beat_direction