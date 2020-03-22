From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Update Haskell package set to LTS 15.5 (plus other fixes)
Date: Sun, 22 Mar 2020 21:47:45 +0000
Message-ID: <83164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83164
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is test-built by Hydra at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates. I'll fix up the remaining errors and merge it on Friday, 2020-03-27 [20:00 CET](http://www.thetimezoneconverter.com/?t=20:00&tz=Berlin). You can watch this live on Twitch at https://www.twitch.tv/peti343.

## TODO

- [ ] Split-out a minimal `nix` docker image: https://github.com/NixOS/docker/pull/13
- [ ] Run `krank` on our override files and collect a TODO list of possibly outdated items.
- [x] Update `all-cabal-hashes` reference.
- [x] Close https://github.com/NixOS/nixpkgs/pull/80355 if it's still open.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83164
base-commit: c4f97342ba8ac84def72328616dd05d005bb4715
