From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gebaar-libinput: init at 0.0.5
Date: Sun, 15 Dec 2019 09:30:36 +0000
Message-ID: <74896.rc357965475@nixpkgs.nixlore.dev>
In-Reply-To: <74896.patch.435b929d52c1@nixpkgs.nixlore.dev>
References: <74896@nixpkgs.nixlore.dev> <74896.patch.435b929d52c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74896#discussion_r357965475
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/gebaar-libinput/default.nix b/pkgs/tools/inputmethods/gebaar-libinput/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, fetchFromGitHub, pkgconfig, cmake, libinput, zlib }:

Not a big deal, but personally I like these to be at least separated with a blank line before the `mkDerivation`, or even better - put each argument in it's own line.
