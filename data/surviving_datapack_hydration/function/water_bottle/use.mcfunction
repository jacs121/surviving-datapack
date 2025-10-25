scoreboard players add @s survivingDatapack.hydration 750
execute if predicate {condition:"random_chance", chance: 0.1} run return 0

scoreboard players remove @s survivingDatapack.hydration 1650
scoreboard players set @s[scores={survivingDatapack.hydration=..0}] survivingDatapack.hydration 0

effect give @s hunger 10 2 true
playsound entity.player.burp player @a ~ ~ ~
advancement revoke @s only surviving_datapack_hydration:use_water_bottle