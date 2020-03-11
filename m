From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Update Haskell package set to LTS 15.3 (plus other fixes)
Date: Wed, 11 Mar 2020 21:42:17 +0000
Message-ID: <82345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82345
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is test-built by Hydra at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates. I'll fix up the remaining errors and merge it on Friday, 2020-03-13 [20:00 CET](http://www.thetimezoneconverter.com/?t=20:00&tz=Berlin). You can watch this live on Twitch at https://www.twitch.tv/peti343.

## TODO

- [x] Update default compiler to GHC 8.8.3.
- [ ] Try running `krank` on our override files.
- [ ] https://github.com/NixOS/docker/pull/13

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82345
base-commit: 423a8b9b4a6e9e1deec219506740f89b3cf81343
