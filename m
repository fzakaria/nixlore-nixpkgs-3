From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] polar-bookshelf: init at 1.0.11
Date: Wed, 07 Nov 2018 02:59:27 +0000
Message-ID: <48610.rc231367454@nixpkgs.nixlore.dev>
In-Reply-To: <48610.rc230562089@nixpkgs.nixlore.dev>
References: <48610@nixpkgs.nixlore.dev> <48610.rc230562089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48610#discussion_r231367454
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +, libXext, libXfixes, libXrender, libXtst, libXScrnSaver
> +, nss, nspr, alsaLib, cups, fontconfig, expat
> +, libudev0-shim, glibc, curl, openssl, nghttp2, gnome3 }:
> +
> +
> +stdenv.mkDerivation rec {
> +  name = "polar-bookshelf-${version}";
> +  version = "1.0.4";

Noted!
