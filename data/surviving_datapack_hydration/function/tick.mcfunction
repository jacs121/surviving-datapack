title @e[type=minecraft:player,gamemode=!adventure, gamemode=!survival, tag=survivingDatapack.hydration.show] actionbar ""
tag @e[type=minecraft:player,gamemode=!adventure, gamemode=!survival] remove survivingDatapack.hydration.show

execute as @e[type=minecraft:player,gamemode=!creative, gamemode=!spectator] unless score @s survivingDatapack.hydration matches -2147483648..2147483647 run scoreboard players set @s survivingDatapack.hydration 11600
execute as @e[type=minecraft:player,scores={survivingDatapack.hydration.died=1..}] run scoreboard players set @s survivingDatapack.hydration 10000

execute as @e[type=minecraft:player,gamemode=!creative, gamemode=!spectator] at @s if biome ~ ~ ~ #surviving_datapack_hydration:is_cold run scoreboard players remove @s[scores={survivingDatapack.hydration=1..}] survivingDatapack.hydration 1
execute as @e[type=minecraft:player,gamemode=!creative, gamemode=!spectator] at @s unless biome ~ ~ ~ #surviving_datapack_hydration:is_hot unless biome ~ ~ ~ #surviving_datapack_hydration:is_cold run scoreboard players remove @s[scores={survivingDatapack.hydration=1..}] survivingDatapack.hydration 4
execute as @e[type=minecraft:player,gamemode=!creative, gamemode=!spectator] at @s if biome ~ ~ ~ #surviving_datapack_hydration:is_hot run scoreboard players remove @s[scores={survivingDatapack.hydration=1..}] survivingDatapack.hydration 10

scoreboard players set @e[type=minecraft:player,scores={survivingDatapack.hydration=..0}] survivingDatapack.hydration 1

execute as @e[type=minecraft:player,gamemode=!creative, gamemode=!spectator] store result storage surviving_datapack_hydration:args hydration int 0.01 run scoreboard players get @s survivingDatapack.hydration
execute as @e[type=minecraft:player,gamemode=!creative, gamemode=!spectator] store result score @s survivingDatapack.hydration.gui run data get storage surviving_datapack_hydration:args hydration

execute as @a[gamemode=!creative, gamemode=!spectator] run function surviving_datapack_hydration:show_gui

execute as @e[type=minecraft:player,gamemode=!creative, gamemode=!spectator, scores={survivingDatapack.hydration.gui=0}] run function surviving_datapack_hydration:dehydration_damage

scoreboard players set @e[type=minecraft:player] survivingDatapack.hydration.died 0