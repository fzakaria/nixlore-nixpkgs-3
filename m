From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Crystal package builder
Date: Mon, 26 Aug 2019 16:36:59 +0000
Message-ID: <67510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67510
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I'll be trying to package [invidious](https://github.com/omarroth/invidious) soon, which uses crystal, so I thought why not first upgrade the crystal infrastructure in nixpkgs a bit.

I put the `buildCrystalPackage` function inside the compiler attributes such that you can select a version with e.g. `pkgs.crystal_0_29.buildCrystalPackage`, which is very simple.

I recommend viewing each commit separately

Ping @manveru @david50407 @peterhoeg 

###### Things done

- [x] Built and tested all of the two crystal packages (the new `crystal2nix` and `mint`)
- [ ] Ensured that relevant documentation is up to date. I don't really feel like writing docs right now

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67510
base-commit: bfcab9807440410715c0167b408b22faf39b8f9b
