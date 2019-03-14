From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junkie: init at 2.8.0
Date: Thu, 14 Mar 2019 19:09:15 +0000
Message-ID: <57510.rc265725576@nixpkgs.nixlore.dev>
In-Reply-To: <57510.patch.1881bd83ccd6@nixpkgs.nixlore.dev>
References: <57510@nixpkgs.nixlore.dev> <57510.patch.1881bd83ccd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57510#discussion_r265725576
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/junkie/default.nix b/pkgs/tools/networking/junkie/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchurl, pkgconfig, libpcap, guile, openssl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "junkie-${version}";

You can just set `pname = "junkie"` instead
