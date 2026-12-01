# BBM Video

Shorts Studio for Claude Code. Give it a raw talking-head recording and it hands back a finished, captioned 9:16 Short.

- Finds the best Shorts inside a long recording, or tightens one you already filmed.
- Cuts silences, stutters and retakes by listening, not just reading the transcript.
- Lays you out full screen, or your screen on top and you below.
- Adds word-by-word captions, a hook title and cards that land on the right word, in your colours.
- Levels the sound to the loudness the platforms expect.
- Runs a quality gate (29 automatic checks plus a 20-test visual check) before it exports.
- Learns from your notes. Tell it what you didn't like and it becomes a rule for next time.

This is a separate, opt-in plugin. You don't need it for anything else BBM set up for you.

## Before you start

| You need | Why |
|---|---|
| **A Mac** (Apple silicon or Intel) | Face tracking uses Apple's built-in Vision framework. It does not run on Windows or Linux. |
| **Claude Code** | Tested on Claude Code. Codex can load the plugin, but it has not been tested there. |
| **About 5 GB of free disk space** | For the tools below and the speech-recognition model. |
| **30 to 45 minutes the first time** | Mostly downloads. After that, setup is instant. |

You don't install the tools by hand. The first time you use it, Claude checks your Mac, tells you exactly what's missing and how big it is, and installs only what you say yes to. For reference, here's what it will ask about:

| Tool | What it does | Rough size |
|---|---|---|
| Apple Command Line Tools | Builds the face tracker on your Mac | about 1 GB |
| Homebrew + ffmpeg | Cuts and encodes the video | about 300 MB |
| Node 22 or newer | Renders the captions and graphics | about 100 MB |
| A small Python environment in `~/.shorts-studio/` | Audio and image checks, speech recognition | 1 to 2 GB |
| Speech-recognition model (Whisper) | Word-by-word timing for captions and cuts | about 1.5 GB, downloaded on first use |
| HyperFrames (downloaded automatically by Node) | Turns the graphics into video | about 200 MB |

## Install

In Terminal, run these two commands:

```
claude plugin marketplace add "Brand-Building-Machine/bbm-buzz-agents#release"
claude plugin install bbm-video@bbm-buzz-agents
```

If you already added the BBM marketplace for another plugin, skip the first command.

Then quit and reopen Claude Code.

## First run

1. Put your recording in a folder of its own (for example `~/Videos/short-1/`).
2. Open Claude Code in that folder.
3. Say: **edit my short**
4. Claude checks your Mac and lists anything missing. Say yes to install it. If it asks for your Mac password, that's the Apple or Homebrew installer, so type it in the Terminal window, never in the chat.
5. Answer its 7 quick questions (your files, your look, layout, how busy the graphics are, the ending). Say **go** to take all the defaults.

The finished Short lands in `deliver/` inside your folder.

**Long recording?** Say: **find the best shorts in this video**

## Optional extras

- **Cleaner voice (Auphonic).** Free for 2 hours a month. Get a key at [auphonic.com](https://auphonic.com), then make a file called `.env` in `~/.shorts-studio/` with one line: `AUPHONIC_API_KEY=your_key`. Never paste the key into the chat.
- **Sound effects and music (Epidemic Sound).** If you have an Epidemic Sound account, Claude can open it in its own built-in browser. You sign in once and it finds the tracks. Your own subscription's licence covers what you publish. Without it, give Claude a music file you own the rights to, or go without music.

No sound-effects library comes with the plugin, so effects need Epidemic Sound or files you supply.

## Updating

```
claude plugin marketplace update bbm-buzz-agents
claude plugin update bbm-video@bbm-buzz-agents
```

Your notes and rules live in `~/.shorts-studio/`, outside the plugin, so updates never wipe them.

## If something goes wrong

- **"runs on a Mac only"**: this computer isn't a Mac. The plugin can't run here.
- **"face_track could not build"**: run `xcode-select --install` in Terminal, finish the installer, then say **edit my short** again.
- **A tool still shows as missing after installing**: quit and reopen Terminal and Claude Code so your Mac picks it up.
- **Anything else**: tell Claude what you saw. It can rerun the setup check at any time if you say **run the shorts-studio setup check**.

## Credits

Shorts Studio is MIT licensed, copyright Claude Video Studio contributors. See `skills/shorts-studio/SOURCE.md` for what was changed for this plugin.
