scoreboard players add @s survivingDatapack.hydration 2500
scoreboard players set @s[scores={survivingDatapack.hydration=10000..}] survivingDatapack.hydration 10000

playsound entity.generic.drink player @a ~ ~ ~
advancement revoke @s only surviving_datapack_hydration:use_pure_water_bottle