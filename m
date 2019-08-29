From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtpass: 1.2.3 -> 1.3.0
Date: Thu, 29 Aug 2019 04:54:31 +0000
Message-ID: <67660.rc318885368@nixpkgs.nixlore.dev>
In-Reply-To: <67660.rc318877840@nixpkgs.nixlore.dev>
References: <67660@nixpkgs.nixlore.dev> <67660.rc318877840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67660#discussion_r318885368
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qtpass/default.nix b/pkgs/applications/misc/qtpass/default.nix
> @@ -1,26 +1,35 @@
> -{ stdenv, mkDerivation, fetchFromGitHub, git, gnupg, pass, qtbase, qtsvg, qttools, qmake, makeWrapper }:
> +{ stdenv, lib, mkDerivation, fetchFromGitHub, fetchpatch
> +, git, gnupg, pass, qtbase, qtsvg, qttools, qmake, makeWrapper

Done.
