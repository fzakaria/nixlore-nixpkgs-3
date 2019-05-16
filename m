From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peercoin: init 0.6.2
Date: Thu, 16 May 2019 11:01:02 +0000
Message-ID: <26508.rc284652356@nixpkgs.nixlore.dev>
In-Reply-To: <26508.rc183454672@nixpkgs.nixlore.dev>
References: <26508@nixpkgs.nixlore.dev> <26508.rc183454672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26508#discussion_r284652356
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/peercoin.nix b/pkgs/applications/altcoins/peercoin.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, fetchFromGitHub
> +, pkgconfig, autoreconfHook
> +, openssl, db48, boost, zlib, miniupnpc
> +, protobuf, utillinux, qt4, qrencode

Seems like most recent release supports qt5 from the .pro file
