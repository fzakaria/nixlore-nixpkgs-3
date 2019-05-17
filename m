From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbill: init at 2.1
Date: Fri, 17 May 2019 18:28:39 +0000
Message-ID: <61548.rc285240260@nixpkgs.nixlore.dev>
In-Reply-To: <61548.rc284657276@nixpkgs.nixlore.dev>
References: <61548@nixpkgs.nixlore.dev> <61548.rc284657276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61548#discussion_r285240260
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xbill/default.nix b/pkgs/games/xbill/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, fetchurl, libX11, libXpm, libXt, motif, ... }:
> +
> +stdenv.mkDerivation rec {
> +  name = "xbill-${version}";

Thanks, I addressed those.
