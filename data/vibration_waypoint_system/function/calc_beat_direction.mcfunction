data modify storage vibration_waypoint_system:args p1 set from entity @s Pos
data modify storage vibration_waypoint_system:args p2 set from entity @n[type=#vibration_waypoint_system:item_frames] Pos

execute store result score x1 survivingDatapack.vibrationWaypointSystem.math run data get storage vibration_waypoint_system:args p1[0]
execute store result score y1 survivingDatapack.vibrationWaypointSystem.math run data get storage vibration_waypoint_system:args p1[1]
execute store result score z1 survivingDatapack.vibrationWaypointSystem.math run data get storage vibration_waypoint_system:args p1[2]

execute store result score x2 survivingDatapack.vibrationWaypointSystem.math run data get storage vibration_waypoint_system:args p2[0]
execute store result score y2 survivingDatapack.vibrationWaypointSystem.math run data get storage vibration_waypoint_system:args p2[1]
execute store result score z2 survivingDatapack.vibrationWaypointSystem.math run data get storage vibration_waypoint_system:args p2[2]

scoreboard players set in survivingDatapack.vibrationWaypointSystem.math 0

scoreboard players operation x1 survivingDatapack.vibrationWaypointSystem.math -= x2 survivingDatapack.vibrationWaypointSystem.math
scoreboard players operation y1 survivingDatapack.vibrationWaypointSystem.math -= y2 survivingDatapack.vibrationWaypointSystem.math
scoreboard players operation z1 survivingDatapack.vibrationWaypointSystem.math -= z2 survivingDatapack.vibrationWaypointSystem.math

scoreboard players operation x1 survivingDatapack.vibrationWaypointSystem.math *= x1 survivingDatapack.vibrationWaypointSystem.math
scoreboard players operation y1 survivingDatapack.vibrationWaypointSystem.math *= y1 survivingDatapack.vibrationWaypointSystem.math
scoreboard players operation z1 survivingDatapack.vibrationWaypointSystem.math *= z1 survivingDatapack.vibrationWaypointSystem.math

scoreboard players operation in survivingDatapack.vibrationWaypointSystem.math += x1 survivingDatapack.vibrationWaypointSystem.math
scoreboard players operation in survivingDatapack.vibrationWaypointSystem.math += y1 survivingDatapack.vibrationWaypointSystem.math
scoreboard players operation in survivingDatapack.vibrationWaypointSystem.math += z1 survivingDatapack.vibrationWaypointSystem.math

scoreboard players operation #temp survivingDatapack.vibrationWaypointSystem.math = in survivingDatapack.vibrationWaypointSystem.math
scoreboard players operation #temp survivingDatapack.vibrationWaypointSystem.math /= out survivingDatapack.vibrationWaypointSystem.math

scoreboard players operation out survivingDatapack.vibrationWaypointSystem.math += #temp survivingDatapack.vibrationWaypointSystem.math
scoreboard players operation out survivingDatapack.vibrationWaypointSystem.math /= #2 survivingDatapack.vibrationWaypointSystem.constant

execute if entity @n[type=#vibration_waypoint_system:item_frames,nbt={Item:{id:"minecraft:recovery_compass",\
    components:{"minecraft:enchantments":{"vibration_waypoint_system:waypoint/encoder":1}}}}] \
        unless score out survivingDatapack.vibrationWaypointSystem.math matches ..100 run return 0

execute if entity @n[type=#vibration_waypoint_system:item_frames,nbt={Item:{id:"minecraft:recovery_compass",\
    components:{"minecraft:enchantments":{"vibration_waypoint_system:waypoint/encoder":2}}}}] \
        unless score out survivingDatapack.vibrationWaypointSystem.math matches ..200 run return 0

execute if entity @n[type=#vibration_waypoint_system:item_frames,nbt={Item:{id:"minecraft:recovery_compass",\
    components:{"minecraft:enchantments":{"vibration_waypoint_system:waypoint/encoder":3}}}}] \
        unless score out survivingDatapack.vibrationWaypointSystem.math matches ..400 run return 0

execute if entity @n[type=#vibration_waypoint_system:item_frames,nbt={Item:{id:"minecraft:recovery_compass",\
    components:{"minecraft:enchantments":{"vibration_waypoint_system:waypoint/encoder":4}}}}] \
        unless score out survivingDatapack.vibrationWaypointSystem.math matches ..800 run return 0

execute if entity @n[type=#vibration_waypoint_system:item_frames,nbt={Item:{id:"minecraft:recovery_compass",\
    components:{"minecraft:enchantments":{"vibration_waypoint_system:waypoint/encoder":5}}}}] \
        unless score out survivingDatapack.vibrationWaypointSystem.math matches ..1600 run return 0

scoreboard players remove out survivingDatapack.vibrationWaypointSystem.math 15
execute if score out survivingDatapack.vibrationWaypointSystem.math matches ..0 run \
    scoreboard players set out survivingDatapack.vibrationWaypointSystem.math 0

execute store result storage vibration_waypoint_system:args distance float 1 run \
    scoreboard players get out survivingDatapack.vibrationWaypointSystem.math
function vibration_waypoint_system:beat with storage vibration_waypoint_system:args