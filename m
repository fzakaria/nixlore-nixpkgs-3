From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] Update Haskell package set to LTS 15.8 (plus other fixes)
Date: Mon, 13 Apr 2020 19:48:08 +0000
Message-ID: <85178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85178
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is test-built by Hydra at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates. I'll fix up the remaining errors and merge it on Friday, 2020-04-17 [20:00 CET](http://www.thetimezoneconverter.com/?t=20:00&tz=Berlin). You can watch this live on Twitch at https://www.twitch.tv/peti343. In addition to the chat features offered by Twitch, there is also a voice conference at https://discord.gg/YTEa3XR that viewers can use to chat with me and with each other.

## TODO

- [x] Confirm that https://github.com/NixOS/nixpkgs/pull/85446 has fixed `ghcWithPackages` for ghc-8.10.x.
- [x] Investigate why `ghc-lib-parser-ex-8.8.5.8` seems to [fail to compile for Niklas](https://buildkite.com/nh2/static-haskell-nix/builds/358#97768331-aaff-4e46-af14-502b2754c144).
- [ ] Split-out a minimal `nix` docker image: https://github.com/NixOS/docker/pull/13
- [ ] Run `krank` on our override files and collect a TODO list of possibly outdated items.
- [x] Update `all-cabal-hashes` reference.
- [x] Merge r-updates, too, if there's time: https://github.com/NixOS/nixpkgs/pull/81307
- [x] Merge https://github.com/NixOS/nixpkgs/pull/84980 *after* we've merged to `master` to get it in for the next session.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85178
base-commit: be9cc0492524a8b2f3f68fb323fcb533384bb864
