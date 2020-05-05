From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Update Haskell package set to LTS 15.11 (plus other fixes)
Date: Tue, 05 May 2020 16:41:24 +0000
Message-ID: <86961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86961
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is test-built by Hydra at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates. I'll fix up the remaining errors and merge it on Friday, 2020-05-08 [20:00 CET](http://www.thetimezoneconverter.com/?t=20:00&tz=Berlin). You can watch this live on Twitch at https://www.twitch.tv/peti343. In addition to the chat features offered by Twitch, there is also a voice conference at https://discord.gg/YTEa3XR that viewers can use to chat with me and with each other.

## TODO

- [x] Add ghcOptions flag to ghcWithPackages wrapper: https://github.com/NixOS/nixpkgs/pull/86948
- [x] Update `all-cabal-hashes` reference.
- [ ] Split-out a minimal `nix` docker image: https://github.com/NixOS/docker/pull/13

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86961
base-commit: 01a1423ddfae052f85dd144d1649f0a5cb7d6885
