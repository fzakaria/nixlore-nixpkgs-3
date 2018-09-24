From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: fix fallout from #46193
Date: Mon, 24 Sep 2018 21:19:42 +0000
Message-ID: <47298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47298
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes an issue reported in https://github.com/NixOS/nixpkgs/pull/46193#issuecomment-424106727.

Enabling `minimal` and `installation-device` profiles at the same time (like `netboot` profile does) started failing after #46193.

###### Things done

- [X] Installers in `./nixos/release.nix` evaluate.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47298
base-commit: 0ce90d58cca7a1318a50268e957f3faa3b80079c
