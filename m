From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] KDE Plasma 5.7 and KDE Frameworks 5.24
Date: Mon, 11 Jul 2016 14:39:22 +0000
Message-ID: <16838.c231754296@nixpkgs.nixlore.dev>
In-Reply-To: <16838@nixpkgs.nixlore.dev>
References: <16838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16838#issuecomment-231754296
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of my packages needed it, forgot which one.

Building all of KDE now with `nix-build -E 'with import <nixpkgs>{}; with pkgs; with stdenv.lib; builtins.filter isDerivation (builtins.attrValues kde5)' -I nixpkgs=.`
