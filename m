From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] Update Haskell package set to LTS 15.2 (plus other fixes)
Date: Mon, 02 Mar 2020 17:23:13 +0000
Message-ID: <81543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81543
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is test-built by Hydra at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates. I'll fix up the remaining errors and merge it on Friday, 2020-03-06 [20:00 CET](http://www.thetimezoneconverter.com/?t=20:00&tz=Berlin). You can watch this live on Twitch at https://www.twitch.tv/peti343.

## TODO

- [x] Process https://github.com/notifications/beta?query=repo%3ANixOS%2Fcabal2nix.
- [x] Try to revive `haskell-ci` build.
- [ ] Try running `krank` on our override files.
- [ ] https://github.com/NixOS/docker/pull/13

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81543
base-commit: cc0cc392cb9d54e446bd9ece6a8dac064f892681
