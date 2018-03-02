From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] German Dictionary for Hunspell
Date: Fri, 02 Mar 2018 03:33:42 +0000
Message-ID: <36155.rc171758326@nixpkgs.nixlore.dev>
In-Reply-To: <36155.patch.4fbea214d4c6@nixpkgs.nixlore.dev>
References: <36155@nixpkgs.nixlore.dev> <36155.patch.4fbea214d4c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36155#discussion_r171758326
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ispell/default.nix b/pkgs/tools/text/ispell/default.nix
> @@ -0,0 +1,47 @@
> +{ stdenv, fetchurl, bison, ncurses }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ispell-3.3.02";

This is outdated, current version is 3.4.00: https://www.cs.hmc.edu/~geoff/ispell.html
