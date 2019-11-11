From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polybar: 3.4.0 -> 3.4.1
Date: Mon, 11 Nov 2019 23:49:11 +0000
Message-ID: <73218.rc344960849@nixpkgs.nixlore.dev>
In-Reply-To: <73218.patch.420142b03c5b@nixpkgs.nixlore.dev>
References: <73218@nixpkgs.nixlore.dev> <73218.patch.420142b03c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73218#discussion_r344960849
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
> @@ -1,5 +1,5 @@
>  { cairo, cmake, fetchFromGitHub, libXdmcp, libpthreadstubs, libxcb, pcre, pkgconfig
> -, python2, stdenv, xcbproto, xcbutil, xcbutilcursor, xcbutilimage
> +, python3, stdenv, xcbproto, xcbutil, xcbutilcursor, xcbutilimage

Is this change part of the requirements of the new version?
