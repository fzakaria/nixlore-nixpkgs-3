From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_attribute_=E2=80=98dfVersion=E2=80=99_missing_while_evaluat?= =?utf-8?q?ing_dwarf=5Ffortress?=
Date: Thu, 31 Mar 2016 14:22:46 +0000
Message-ID: <13985.c203961258@nixpkgs.nixlore.dev>
In-Reply-To: <13985@nixpkgs.nixlore.dev>
References: <13985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13985#issuecomment-203961258
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a checkout of the master branch I got : 

```
error: while evaluating the attribute ‘dwarf-fortress.override’ at /tmp/nixpkgs/pkgs/games/dwarf-fortress/default.nix:16:5:
while evaluating ‘callPackageWith’ at /tmp/nixpkgs/lib/customisation.nix:93:35, called from /tmp/nixpkgs/pkgs/games/dwarf-fortress/default.nix:16:22:
while evaluating ‘makeOverridable’ at /tmp/nixpkgs/lib/customisation.nix:54:24, called from /tmp/nixpkgs/lib/customisation.nix:97:8:
while evaluating anonymous function at /tmp/nixpkgs/pkgs/games/dwarf-fortress/wrapper/default.nix:1:1, called from /tmp/nixpkgs/lib/customisation.nix:56:12:
while evaluating anonymous function at /tmp/nixpkgs/pkgs/games/dwarf-fortress/wrapper/default.nix:39:17, called from /tmp/nixpkgs/pkgs/games/dwarf-fortress/wrapper/default.nix:39:8:
attribute ‘dfVersion’ missing, at /tmp/nixpkgs/pkgs/games/dwarf-fortress/wrapper/default.nix:39:20
```
