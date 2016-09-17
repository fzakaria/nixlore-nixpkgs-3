From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libagar: init at 1.5
Date: Sat, 17 Sep 2016 15:59:49 +0000
Message-ID: <18070.c247784502@nixpkgs.nixlore.dev>
In-Reply-To: <18070@nixpkgs.nixlore.dev>
References: <18070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18070#issuecomment-247784502
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched from _groff_ to _mandoc_. _libagar.devdoc_ rendered with readable and good quality docs by both _man-db_'s and _mandoc_'s _man_. Also, `nix-build nixos/release.nix --attr manual --show-trace` & `nix-build ./pkgs/top-level/release.nix --attr tarball --show-trace` run without error as well.
