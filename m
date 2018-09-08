From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos: release.nix: add `configuration` parameter
Date: Sat, 08 Sep 2018 21:52:59 +0000
Message-ID: <46400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46400
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I wanted to build stuff in `release.nix` with `doCheckByDefault` of #39464 enabled.

###### Things done

- [X] It works as expected when needed.
- [X] Noop by default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46400
base-commit: d2ab091dd308b99e4912b805a5eb088dd536adb9
