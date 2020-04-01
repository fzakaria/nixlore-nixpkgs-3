From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] Update Haskell package set to LTS 15.6 (plus other fixes)
Date: Wed, 01 Apr 2020 11:37:07 +0000
Message-ID: <83963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83963
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is test-built by Hydra at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates. I'll fix up the remaining errors and merge it on Friday, 2020-04-03 [20:00 CET](http://www.thetimezoneconverter.com/?t=20:00&tz=Berlin). You can watch this live on Twitch at https://www.twitch.tv/peti343.

## TODO

- [ ] Split-out a minimal `nix` docker image: https://github.com/NixOS/docker/pull/13
- [ ] Run `krank` on our override files and collect a TODO list of possibly outdated items.
- [x] Update `all-cabal-hashes` reference.
- [ ] Merge r-updates, too, if there's time: https://github.com/NixOS/nixpkgs/pull/81307

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83963
base-commit: 1d7a795fcd7f66acd3d49735a5760066c5bb335a
