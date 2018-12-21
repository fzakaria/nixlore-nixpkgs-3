From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licenses.nasa13: mark as free
Date: Fri, 21 Dec 2018 23:26:57 +0000
Message-ID: <52629.c449522677@nixpkgs.nixlore.dev>
In-Reply-To: <52629@nixpkgs.nixlore.dev>
References: <52629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52629#issuecomment-449522677
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In cases where we have access to the source code, but the software isn’t available under a free license, what we have been doing so far (as far as I can tell), is to mark that software as unfree.

Examples:
-  https://github.com/NixOS/nixpkgs/blob/46dc76b60b2c2736920fd05b8c6069629a302e41/pkgs/applications/networking/cloudflared/default.nix
-  https://github.com/NixOS/nixpkgs/blob/78bc2f9800db2036471963702e038b4f9371593d/pkgs/applications/editors/aseprite/default.nix
-  https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/applications/editors/bonzomatic/default.nix
- https://github.com/NixOS/nixpkgs/blob/5051c68c73d6f0fefd0fee25573dbb6c88696e37/pkgs/development/ocaml-modules/cpdf/default.nix
- https://github.com/NixOS/nixpkgs/blob/76c7a8bac083522ea10ba43f699421ca64007708/pkgs/games/xsnow/default.nix

The last ~3 are particularly relevant because they are examples of software where redistribution is explicitly allowed, but the software is still not available under a free license, and so is therefore marked as unfree.
