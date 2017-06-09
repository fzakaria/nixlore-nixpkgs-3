From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: reinit at 1.0.8
Date: Fri, 09 Jun 2017 15:53:43 +0000
Message-ID: <23985.rc121160881@nixpkgs.nixlore.dev>
In-Reply-To: <23985.rc120934252@nixpkgs.nixlore.dev>
References: <23985@nixpkgs.nixlore.dev> <23985.rc120934252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23985#discussion_r121160881
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/zcash/default.nix b/pkgs/applications/altcoins/zcash/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, libsodium, fetchFromGitHub, wget, pkgconfig, autoreconfHook, openssl, db62, boost
> +, zlib, gtest, gmock, miniupnpc, callPackage, gmp, qt4, utillinux, protobuf, qrencode, libevent
> +, withGui }:
> +
> +let snark        = callPackage ./snark { inherit boost openssl; };

Oh okay, in that case never mind my comment! Thanks for cluing me in :)
