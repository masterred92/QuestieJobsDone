<p align="center"><img src="media/logo.png" alt="Questie: Job's Done logo" width="200"></p>

# Questie: Job's Done (WoW: Forever) v1.1.2

[![MasterRed](https://img.shields.io/badge/MasterRed-Play%20smarter%20%7C%20Know%20more-DB353A?labelColor=141416)](https://github.com/masterred92) ![Independent developer](https://img.shields.io/badge/Independent-Developer-E7E7EA?labelColor=141416)

**Hear the familiar peon announcement when Questie reports completed objectives.**

[Explore the MasterRed addon collection](https://github.com/masterred92)


[![Tests](https://github.com/masterred92/QuestieJobsDone/actions/workflows/tests.yml/badge.svg)](https://github.com/masterred92/QuestieJobsDone/actions/workflows/tests.yml) [![WoW: Forever](https://img.shields.io/badge/WoW%3A%20Forever-Interface%2016001-c8a165)](https://github.com/masterred92/QuestieJobsDone/blob/main/QuestieJobsDone.toc) [![Release](https://img.shields.io/github/v/release/masterred92/QuestieJobsDone?label=release)](https://github.com/masterred92/QuestieJobsDone/releases) [![License: MIT](https://img.shields.io/github/license/masterred92/QuestieJobsDone)](https://github.com/masterred92/QuestieJobsDone/blob/main/LICENSE)

Finish the last kill or pick up the last item and the peon says **"Job's done!"**. A line in chat tells you which quest is ready to hand in.

- **Uses Questie's public API.** It fires when Questie reports that a quest's objectives are done, once per quest, and again for repeatable quests after you turn them in.
- **Voices:** Peon "Job's done!" (default), Peon "Ready to work!" or Peasant "Ready to work." (`/jd voice`).
- **Plays nicely with Questie's own sound.** Questie has its own quest-complete sound option, off by default. If you turn it on, this addon goes quiet and only prints the chat line, so you never hear two sounds. The lines are also added to LibSharedMedia, so you can pick them in Questie's own sound dropdown if you prefer.
- **Optional party line** (`/jd party`, off by default): "Job's done: <quest>" to your 5-player group, at most once every 10 seconds, never in raids.
- Quests that were already complete when you logged in stay quiet. Sounds come from the client; nothing is bundled.

<p align="center"><img src="media/screenshots/banner.png" alt="Questie: Job's Done preview" width="560"></p>
<p align="center"><img src="media/screenshots/mockup-quest.png" alt="Questie: Job's Done preview" width="560"></p>

**Needs:** Required: [Questie](https://www.curseforge.com/wow/addons/questie) 12.3.1 or newer (uses Questie's public API).

**Works with:** Questie (required). Never talks over BRBoss, Wipe & Win Lines or a Grunt Count countdown.

## Download
- **CurseForge:** https://www.curseforge.com/wow/addons/questie-jobs-done. Author: [MasterRed92](https://www.curseforge.com/members/masterred/projects).
- **Wago Addons:** link coming as soon as the project is live.
- **GitHub:** [Releases](https://github.com/masterred92/QuestieJobsDone/releases) · [Issues](https://github.com/masterred92/QuestieJobsDone/issues)
- **More by Kenny:** [NeutralFlip](https://github.com/masterred92/NeutralFlip) · [GoldPerSpot](https://github.com/masterred92/GoldPerSpot) · [all WoW: Forever addons](https://github.com/masterred92/wow-forever-addons)

## Commands
`/jd` help · `/jd test` · `/jd voice` · `/jd party` · `/jd mute` · `/jd quiet`

## Install
Put the `QuestieJobsDone` folder in `World of Warcraft\_forever_\Interface\AddOns\` and restart the game or `/reload`.

## In-game test checklist (launch day)
1. Listed in AddOns with its icon, with Questie enabled.
2. `/jd test` plays 'Job's done!'.
3. Finish a kill quest's last objective: one 'Job's done!' plus a chat line, even if the last kill finishes two objectives.
4. Turn on Questie's own quest-complete sound: this addon stays silent and only prints the line.
5. In a party with `/jd party` on, the party line posts once.

## Licence
MIT. Written from scratch; no code copied from other addons. Free, no paid features. It doesn't automate gameplay: everything it does is a reaction you can see or something you typed.

## Development
`tests/run.sh [path-to-wow-ui-source-forever]` runs `luac -p`, luacheck, the mock-client tests and (with a path) an API check against Blizzard's Forever UI source and the host addons' source. GitHub Actions runs the tests on every push. The release workflow is a manual dry run that builds the zip with [BigWigsMods/packager](https://github.com/BigWigsMods/packager); publishing is switched off until the Wago project ID is added (see the comments in `.github/workflows/release.yml`).

## More from MasterRed

- [BRBoss](https://github.com/masterred92/BRBoss)
- [Grunt Count](https://github.com/masterred92/GruntCount)
