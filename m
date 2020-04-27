From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] Update Haskell package set to LTS 15.10 (plus other fixes)
Date: Mon, 27 Apr 2020 09:47:37 +0000
Message-ID: <86116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86116
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is test-built by Hydra at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates. I'll fix up the remaining errors and merge it on Friday, 2020-05-01 [20:00 CET](http://www.thetimezoneconverter.com/?t=20:00&tz=Berlin). You can watch this live on Twitch at https://www.twitch.tv/peti343. In addition to the chat features offered by Twitch, there is also a voice conference at https://discord.gg/YTEa3XR that viewers can use to chat with me and with each other.

## TODO

- [x] Run `krank` on our override files and collect a TODO list of possibly outdated items: https://github.com/NixOS/nixpkgs/issues/86500
- [x] Update `all-cabal-hashes` reference.
- [ ] Split-out a minimal `nix` docker image: https://github.com/NixOS/docker/pull/13
- [x] Merge `r-updates` if there's time: https://github.com/NixOS/nixpkgs/pull/86081

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86116
base-commit: 0d49162aa0c4799cc508c06620bd7816a30f8a60
