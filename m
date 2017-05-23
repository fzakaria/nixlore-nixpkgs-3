From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rtmidi: propagate alsaLib
Date: Tue, 23 May 2017 17:55:01 +0000
Message-ID: <26028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26028
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
rtmidi.pc (package-config) requires alsa. However alsaLib is not propagated so it must be added explicitly


### Steps to reproduce
try to compile something in a nix-shell requiring rtmidi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26028
