From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polybar: 3.4.0 -> 3.4.1
Date: Mon, 25 Nov 2019 16:35:35 +0000
Message-ID: <73218.rc350293310@nixpkgs.nixlore.dev>
In-Reply-To: <73218.rc344960849@nixpkgs.nixlore.dev>
References: <73218@nixpkgs.nixlore.dev> <73218.rc344960849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73218#discussion_r350293310
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
> @@ -1,5 +1,5 @@
>  { cairo, cmake, fetchFromGitHub, libXdmcp, libpthreadstubs, libxcb, pcre, pkgconfig
> -, python2, stdenv, xcbproto, xcbutil, xcbutilcursor, xcbutilimage
> +, python3, stdenv, xcbproto, xcbutil, xcbutilcursor, xcbutilimage

It is, polybar now supports only Python 3.X.
