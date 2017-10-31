From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Explain how to fix problems in hackage-packages.nix
Date: Tue, 31 Oct 2017 00:18:26 +0000
Message-ID: <31014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31014
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comments in package-packages.nix only explain that it's an auto-generated file and only tell users to not edit the file, without giving any hints as to how to fix problems with it.  I suggest improving the comment documentation in this file especially for problems related to library name mappings from cabal to Nix, since there are likely a lot of holes.  See: https://github.com/NixOS/cabal2nix/pull/309

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31014
