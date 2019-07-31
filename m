From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: modernize derivation
Date: Wed, 31 Jul 2019 06:13:56 +0000
Message-ID: <65608.rc309052506@nixpkgs.nixlore.dev>
In-Reply-To: <65608.rc309014185@nixpkgs.nixlore.dev>
References: <65608@nixpkgs.nixlore.dev> <65608.rc309014185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65608#discussion_r309052506
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/makemkv/default.nix b/pkgs/applications/video/makemkv/default.nix
> @@ -1,34 +1,48 @@
> -{ stdenv, fetchurl
> -, openssl, qt5, libGLU_combined, zlib, pkgconfig, libav

The MakeMKV page recommends a recent ffmpeg, so I have changed the dependency to ffmpeg as you suggested. Also seems to work well.
