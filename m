From: "SongWithoutWords" <SongWithoutWords@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dwarf-fortress-full package is mentioned in dwarf-fortress/default.nix but doesn't appear to be available
Date: Sun, 12 Aug 2018 19:41:00 +0000
Message-ID: <44944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44944
X-GitHub-Login: SongWithoutWords
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A package called dwarf-fortress-full is mentioned here:

https://github.com/NixOS/nixpkgs/blob/7c66a902ce342036a63146a9b7ebd92d9d9ad287/pkgs/games/dwarf-fortress/default.nix#L7-L8

And appears to be exported here:
https://github.com/NixOS/nixpkgs/blob/7c66a902ce342036a63146a9b7ebd92d9d9ad287/pkgs/games/dwarf-fortress/lazy-pack.nix#L19-L24

I'm on NixOS version 18.03 and just ran `nixos-rebuild switch --upgrade`, but this package doesn't appear to be available (I can't find it on the nix-package website either https://nixos.org/nixos/packages.html#dwarf-fortress). I don't know enough about the nix packaging system to know why this might be.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44944
