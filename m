From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/52] Update Haskell package set to LTS 15.1 (plus other fixes)
Date: Tue, 11 Feb 2020 11:36:02 +0000
Message-ID: <79819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79819
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is test-built by Hydra at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates. I'll fix up the remaining errors and merge it on Friday, 2020-02-29 [20:00 CET](http://www.thetimezoneconverter.com/?t=21:00&tz=Berlin). You can watch this live on Twitch at https://www.twitch.tv/peti343.

## TODO

- [x] Switch default compiler to ghc-8.8.2.
- [x] Update list of core libraries and compiler version in `hackage2nix.yaml`.
- [ ] Try to revive `haskell-ci` build.
- [ ] Try running `krank` on our override files.
- [ ] https://github.com/NixOS/docker/pull/13

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79819
base-commit: a1ce8740facd1dce8e79b0b92d661d6bbedbf551
