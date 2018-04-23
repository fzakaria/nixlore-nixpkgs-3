From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peercoin: init 0.6.2
Date: Mon, 23 Apr 2018 16:18:56 +0000
Message-ID: <26508.rc183454672@nixpkgs.nixlore.dev>
In-Reply-To: <26508.patch.0d857af28673@nixpkgs.nixlore.dev>
References: <26508@nixpkgs.nixlore.dev> <26508.patch.0d857af28673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26508#discussion_r183454672
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/peercoin.nix b/pkgs/applications/altcoins/peercoin.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, fetchFromGitHub
> +, pkgconfig, autoreconfHook
> +, openssl, db48, boost, zlib, miniupnpc
> +, protobuf, utillinux, qt4, qrencode

I think we should use qt5 if possible. Qt4 is soon to be deprecated.
