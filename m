From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package some DNS security tools
Date: Mon, 20 May 2019 04:20:58 +0000
Message-ID: <61714.rc285425219@nixpkgs.nixlore.dev>
In-Reply-To: <61714.patch.c29a5296189d@nixpkgs.nixlore.dev>
References: <61714@nixpkgs.nixlore.dev> <61714.patch.c29a5296189d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61714#discussion_r285425219
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dnsenum/default.nix b/pkgs/tools/security/dnsenum/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, makeWrapper, perl, perlPackages }:
> +
> +stdenv.mkDerivation rec {
> +  name = "dnsenum-${version}";

I favor pname="dnsenum"
