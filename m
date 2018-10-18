From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Jack tools
Date: Thu, 18 Oct 2018 20:57:59 +0000
Message-ID: <48684.rc226463121@nixpkgs.nixlore.dev>
In-Reply-To: <48684.patch.c73b67a0d900@nixpkgs.nixlore.dev>
References: <48684@nixpkgs.nixlore.dev> <48684.patch.c73b67a0d900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48684#discussion_r226463121
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/jack-tools/default.nix b/pkgs/tools/audio/jack-tools/default.nix
> @@ -0,0 +1,72 @@
> +{ stdenv, fetchgit, pkgconfig, libjack2, alsaLib, libGL, libGLU
> +,freeglut, libsndfile, libsamplerate, liblo, ncurses, libtool, xorg, asciidoc, libxslt, libxml2 }:
> +
> +stdenv.mkDerivation rec {
> +  name = "jack-tools-${version}";
> +  version = "20131226";

6f2a666d6859e7ef764145a73bdd5985ff850173 should be version `unstable-2018-04-20`
