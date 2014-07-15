From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] SDL_mixer : add option to enable FluidSynth for playing MIDIs with SF2s
Date: Tue, 15 Jul 2014 19:32:50 +0000
Message-ID: <3290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3290
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fluidsynth is used to enable SDL_mixer to use Soundfonts to play MIDI files, this is invaluable for MIDI programs that use SDL_mixer. Also a small bug with enableNativeMidi was fixed

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3290
base-commit: 889b3f5f83bc788b35220fb568b117a4399b5a15
