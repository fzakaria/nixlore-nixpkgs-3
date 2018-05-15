From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell generic-builder: add doHpack (defaults to false)
Date: Tue, 15 May 2018 16:15:47 +0000
Message-ID: <40557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40557
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up on https://github.com/NixOS/nixpkgs/issues/25010

I've verified that `nix-build -A haskellPackages.mtl` is a noop with this change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40557
base-commit: d0210b0fdc5701eeaf5d2b546c90e69d3addafeb
