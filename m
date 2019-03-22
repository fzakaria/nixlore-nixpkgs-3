From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: possible further enhancements
Date: Fri, 22 Mar 2019 05:21:10 +0000
Message-ID: <58109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58109
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Ideas for things we might want to look into enabling for Chromium:
1. use system `ffmpeg`, the blocking issue has been resolved: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/common.nix#L71
2. consider enabling `link_pulseaudio`: https://cs.chromium.org/chromium/src/media/media_options.gni?rcl=master&l=36
3. enable hevc demuxing: https://cs.chromium.org/chromium/src/media/media_options.gni?rcl=master&l=72

Possibly more, wanted to open this before I forget and while I'm testing other chromium changes.


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58109
