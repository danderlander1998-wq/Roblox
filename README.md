# Roblox Blaster

A mouse-aimed Roblox Studio tool. The client sends the aim point. The server checks that the player has the tool equipped, enforces the fire rate, and raycasts to determine the hit.

## Setup in Roblox Studio

1. In Explorer, add a Tool called `Blaster` to `StarterPack`.
2. Add a Part called `Handle` to the Tool. Set `Anchored` and `CanCollide` to false.
3. Add a RemoteEvent called `Fire` to the Tool.
4. Add a LocalScript called `Aim` to the Tool and paste in the contents of [Aim.client.luau](Aim.client.luau).
5. Add a Script called `Shoot` to the Tool and paste in the contents of [Shoot.server.luau](Shoot.server.luau).

## Try it

Add a rig to Workspace, press **Play**, equip the Blaster, and click the rig. Each hit deals 25 damage, so four hits should deplete a 100-health rig if no health regenerates. Put a wall between you and the rig to check that the wall blocks the shot. Watch the rig's health bar for feedback.
