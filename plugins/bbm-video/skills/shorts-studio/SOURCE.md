# Source and distribution

Shorts Studio v2 (27 Oct 2026), MIT licence, copyright Claude Video Studio contributors (see LICENSE in this folder).

Changes for this plugin:
- Personal names, private verdict attributions, account licence notes and machine paths from the original build were removed or made generic.
- The full-screen speaker layout type is called `full` (it had a personal name before). The visual gate already used `full`.
- No compiled binaries ship. `scripts/doctor.sh` builds the face tracker from `scripts/face_track.swift`, and `gate/check.py` builds `gate/bin/vision` from `gate/vision.swift`, on the owner's Mac.
- The gate's contact-sheet font is not bundled; the gate falls back to the system default.
- The sound-effects kit is not bundled. Sound effects come from the owner's Epidemic Sound account (optional) or files the owner supplies.
- Installs need the owner's yes.

Built on HyperFrames (HTML + GSAP rendered to video) and ffmpeg. GSAP (`engine/shared/hf/gsap.min.js`) keeps its own licence header.
