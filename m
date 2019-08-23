From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace stdenv.mkDerivation with mkDerivation from an overlay for qt
Date: Fri, 23 Aug 2019 23:44:27 +0000
Message-ID: <67370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67370
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so let's say there is a package that has issues with Qt since the lattest updates (such as ckb-next)
and i wish to replace its `stdenv.mkDerivation` to just `mkDerivation` from a nix overlay without modifying the original default.nix and have the whole thing called by `libsForQt5.callPackage` instead of regular `callPackage`

How am i supposed to do so ? is it even possible with the current functions ? 
Basically i want to change the way it is declared as a derivation but keep its content ^

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67370
