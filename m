From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell packages pipes binary won't build
Date: Sat, 19 Nov 2016 14:37:30 +0000
Message-ID: <20553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20553
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The tests for the pipes-binary haskell library depend on an old version of binary (<0.8). Potential fix is to disable the tests:

[#20545](https://github.com/NixOS/nixpkgs/pull/20545/commits/3adc6516f862d6fed3d47688dcc5aaf7c19fc1f1)

### Steps to reproduce

nix-shell -p haskellPackages.pipes-binary

## Technical details

* System: NixOS 17.03pre95306.a24728f (Gorilla)
* Nix version: 1.11.4
* Nixpkgs version: 17.03pre95406.a24728f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20553
