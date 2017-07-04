From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ntfs3g: change package name
Date: Tue, 04 Jul 2017 16:37:34 +0000
Message-ID: <27119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27119
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was being parsed incorrectly, as noted on
https://github.com/NixOS/nix/issues/1440
nix-repl> builtins.parseDrvName ntfs3g.name
{ name = "ntfs"; version = "3g-2017.3.23"; }

@dezgeg: any better idea?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27119
base-commit: 92df3cc98e4b7a964f8c25b1bbd2589bac093db0
