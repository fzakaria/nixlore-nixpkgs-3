From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostscript: 9.50 -> 9.52, jbig2dec: 0.17 -> 0.18
Date: Sun, 31 May 2020 13:36:19 +0000
Message-ID: <87815.rc432947904@nixpkgs.nixlore.dev>
In-Reply-To: <87815.rc432946779@nixpkgs.nixlore.dev>
References: <87815@nixpkgs.nixlore.dev> <87815.rc432946779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87815#discussion_r432947904
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jbig2dec/default.nix b/pkgs/development/libraries/jbig2dec/default.nix
> @@ -1,18 +1,18 @@
> -{ stdenv, fetchurl, python3, autoconf }:
> +{ stdenv, fetchurl, python3, autoreconfHook }:
>  
>  stdenv.mkDerivation rec {
> -  name = "jbig2dec-0.17";
> +  name = "jbig2dec-0.18";

Sure, updated (& rebased on current staging), thanks!
