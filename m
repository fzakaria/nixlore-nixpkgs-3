From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrectsel: init at 0.3.2
Date: Wed, 14 Dec 2016 23:58:52 +0000
Message-ID: <21153.rc92518332@nixpkgs.nixlore.dev>
In-Reply-To: <21153.patch.e4aa551e12b2@nixpkgs.nixlore.dev>
References: <21153@nixpkgs.nixlore.dev> <21153.patch.e4aa551e12b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21153#discussion_r92518332
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xrectsel/default.nix b/pkgs/tools/X11/xrectsel/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchurl, autoconf, automake, libX11 }:
> +
> +stdenv.mkDerivation rec {
> +  name = "xrectsel-${version}";
> +  version = "0.3.2";
> +
> +  src = fetchurl {

same here.
