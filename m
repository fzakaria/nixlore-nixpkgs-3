From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: Fix pkgs exporting
Date: Thu, 19 Mar 2020 20:22:38 +0000
Message-ID: <82960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82960
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This needs adjustment after dcdd232939232d04c1132b4cc242dd3dac44be8c from https://github.com/NixOS/nixpkgs/pull/82751

Discovered thanks to the report by @samueldr

###### Things done

- [x] Checked that `nix-instantiate --eval '<nixpkgs/nixos>' -A pkgs` now works

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82960
base-commit: c8edc08dc477ce2de29a95e77444bb84928a2e57
