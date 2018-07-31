From: "DeltaEvo" <DeltaEvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrcpy: init at v1.2
Date: Tue, 31 Jul 2018 14:59:36 +0000
Message-ID: <44249.rc206563433@nixpkgs.nixlore.dev>
In-Reply-To: <44249.rc206523738@nixpkgs.nixlore.dev>
References: <44249@nixpkgs.nixlore.dev> <44249.rc206523738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44249#discussion_r206563433
X-GitHub-Login: DeltaEvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, fetchurl, fetchFromGitHub, makeWrapper
> +, meson
> +, ninja
> +, pkgconfig
> +
> +, androidsdk
> +, ffmpeg

Ah yes your right :joy:  https://github.com/haasn/mpvhq-old/wiki/FFmpeg-versus-Libav
