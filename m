From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: init at v1.4.5
Date: Wed, 04 Jul 2018 02:28:09 +0000
Message-ID: <42103.rc199994600@nixpkgs.nixlore.dev>
In-Reply-To: <42103.rc199988786@nixpkgs.nixlore.dev>
References: <42103@nixpkgs.nixlore.dev> <42103.rc199988786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42103#discussion_r199994600
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/glava/default.nix b/pkgs/applications/misc/glava/default.nix
> @@ -0,0 +1,85 @@
> +{ stdenv, fetchurl, fetchFromGitHub, pkgconfig
> +, libGL, libX11, libXext, python3, libXrandr, libXrender, libpulseaudio, libXcomposite
> +, enableGlfw ? false, glfw }:

It doesn't seem to be a required dependency so I just left it out by default.
`GLFW 3.1+ (optional, disable with DISABLE_GLFW=1)`
