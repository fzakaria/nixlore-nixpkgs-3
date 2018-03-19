From: "hschaeidt" <hschaeidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stabber: init at 2016-11-09
Date: Mon, 19 Mar 2018 20:43:29 +0000
Message-ID: <36988.rc175578633@nixpkgs.nixlore.dev>
In-Reply-To: <36988.rc175268233@nixpkgs.nixlore.dev>
References: <36988@nixpkgs.nixlore.dev> <36988.rc175268233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36988#discussion_r175578633
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/stabber/default.nix b/pkgs/misc/stabber/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, glib, expat
> +, libmicrohttpd
> +}:
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  name = "stabber-${version}";

sure, thanks for the hint. i haven't seen that part in the manual yet.
package is updated.
