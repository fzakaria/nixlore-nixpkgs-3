From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] SDL_mixer : add option to enable FluidSynth for playing MIDIs with SF2s
Date: Tue, 15 Jul 2014 19:05:34 +0000
Message-ID: <3288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3288
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables the SDL_SOUNDFONTS environment variable and allows it to be set to a SF2 file by the user. This is the only way Soundfonts will work with Timidity currently, and it is invaluable for retro gamers that have MIDI games in their collection

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3288
base-commit: 889b3f5f83bc788b35220fb568b117a4399b5a15
