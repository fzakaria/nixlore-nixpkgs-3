From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] SDL_mixer : add option to enable FluidSynth for playing MIDIs with SF2s
Date: Tue, 15 Jul 2014 19:22:06 +0000
Message-ID: <3289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3289
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the option to play MIDI files with SF2 soundfonts via FluidSynth using an environment variable(SDL_SOUNDFONTS). This is invaluable to retro gamers with MIDI games in their collection. Also a minor bug was fixed concerning enableNativeMidi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3289
base-commit: 889b3f5f83bc788b35220fb568b117a4399b5a15
