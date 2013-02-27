From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Make nix build gcc and nix on Illumos (tested in SmartOS zone)
Date: Wed, 27 Feb 2013 19:17:36 +0000
Message-ID: <342.c14193118@nixpkgs.nixlore.dev>
In-Reply-To: <342@nixpkgs.nixlore.dev>
References: <342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342#issuecomment-14193118
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of these changes certainly can't go directly to master, rather to stdenv-updates (gnumake and gcc change).

Moreover, there's already some work done on gcc->4.7 transition on https://github.com/NixOS/nixpkgs/compare/stdenv-updates...stdenv-updates-gcc47, including some of the libraries you updated. I'm afraid these may clash eventualy.
