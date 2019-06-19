From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Taffybar/Haskell GI packages broken
Date: Wed, 19 Jun 2019 04:44:29 +0000
Message-ID: <63500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63500
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix/NixOS users have been complaining that the taffybar haskell package seems to be broken in the latest versions of nixpkgs. It seems that this breakage is due to the fact that old versions of haskell-gi and packages generated from it are on old versions.

I've written an overlay, that bumps the relevant packages to the versions needed to make everything work here:

https://github.com/taffybar/taffybar/blob/b3ca25b0f6656f2da97c8701247519f9300a28c3/environment.nix#L17

What needs to be done to bump the versions of those packages in haskellPackages. @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63500
