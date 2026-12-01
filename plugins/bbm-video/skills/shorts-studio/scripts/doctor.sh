#!/usr/bin/env bash
# doctor.sh: check the tools this skill needs. Prints one fix command for each missing tool.
ok=1
say() { printf '%-11s %s\n' "$1" "$2"; }
S="$(cd "$(dirname "$0")/.." && pwd)"
if [ "$(uname -s)" != "Darwin" ]; then echo "shorts-studio runs on a Mac only (it uses Apple Vision for face tracking). This computer is $(uname -s)."; exit 1; fi
command -v swiftc >/dev/null && say swift ok || { say swift "missing. Fix: xcode-select --install (Apple Command Line Tools, about 1 GB)"; ok=0; }
if command -v node >/dev/null; then
  v=$(node -p 'process.versions.node.split(".")[0]')
  if [ "$v" -ge 22 ]; then say node "ok ($(node -v))"; else say node "too old ($(node -v)). Fix: install Node 22 or newer from https://nodejs.org"; ok=0; fi
else say node "missing. Fix: install Node 22 or newer from https://nodejs.org"; ok=0; fi
for t in ffmpeg ffprobe; do command -v $t >/dev/null && say $t ok || { say $t "missing. Fix: brew install ffmpeg"; ok=0; }; done
command -v python3 >/dev/null && say python3 ok || { say python3 "missing. Fix: brew install python"; ok=0; }
V=~/.shorts-studio/venv/bin/python
"$V" -c "import numpy, scipy, soundfile, pyloudnorm, cv2, PIL" 2>/dev/null && say venv ok || { say venv "missing. Fix: python3 -m venv ~/.shorts-studio/venv && ~/.shorts-studio/venv/bin/pip install numpy scipy soundfile pyloudnorm opencv-python pillow openai-whisper"; ok=0; }
command -v whisper-cli >/dev/null || command -v whisper-cpp >/dev/null && say whisper ok || say whisper "not found yet. If captions fail: brew install whisper-cpp"
[ -x ~/.shorts-studio/venv/bin/whisper ] && say whisper-py ok || say whisper-py "missing (transcribe.py). Fix: ~/.shorts-studio/venv/bin/pip install openai-whisper"
if [ -n "$AUPHONIC_API_KEY" ] || grep -qs '^AUPHONIC_API_KEY=' .env ~/.shorts-studio/.env; then
  say auphonic "key found (not shown)"
else
  say auphonic "no key (optional). For a studio-clean voice add AUPHONIC_API_KEY=your_key to a .env file in this folder. Get it at https://auphonic.com"
fi
# face tracker: built from source on this Mac (nothing prebuilt ships with the plugin)
if command -v swiftc >/dev/null; then
  if [ ! -x "$S/bin/face_track" ] || [ "$S/scripts/face_track.swift" -nt "$S/bin/face_track" ]; then
    mkdir -p "$S/bin"
    if swiftc -O "$S/scripts/face_track.swift" -o "$S/bin/face_track" 2>/dev/null; then say face_track "built"
    else
      built=0; for sdk in $(ls -d /Library/Developer/CommandLineTools/SDKs/MacOSX1*.sdk 2>/dev/null | sort -r); do
        swiftc -O -sdk "$sdk" "$S/scripts/face_track.swift" -o "$S/bin/face_track" 2>/dev/null && { built=1; break; }; done
      [ $built = 1 ] && say face_track "built" || { say face_track "could not build. Fix: xcode-select --install, then run this again"; ok=0; }
    fi
  else say face_track ok; fi
fi
[ $ok = 1 ] && echo "ready" || { echo "fix the lines above, then run this again"; exit 1; }
