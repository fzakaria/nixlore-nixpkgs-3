From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Have ghcWithPackages propagate NIX_GHC_LIBDIR/ NIX_GHC_DOCDIR
Date: Mon, 19 Nov 2018 09:32:24 +0000
Message-ID: <50694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50694
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

as shellFor already does https://github.com/NixOS/nixpkgs/pull/46453 . 

Missing these variables mean some tools won't work out of the box such as HIE and the user 
https://github.com/domenkozar/hie-nix/issues/27

So far I used to export the variable manually (which is a pain).
I am on nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50694
