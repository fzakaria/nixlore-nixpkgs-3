From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokoscreen-beta: init at 2.5.8
Date: Tue, 07 May 2019 00:21:35 +0000
Message-ID: <61053.rc281423246@nixpkgs.nixlore.dev>
In-Reply-To: <61053.rc281371164@nixpkgs.nixlore.dev>
References: <61053@nixpkgs.nixlore.dev> <61053.rc281371164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61053#discussion_r281423246
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vokoscreen-beta/default.nix b/pkgs/applications/video/vokoscreen-beta/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, fetchFromGitHub
> +, pkgconfig, qtbase, qttools, qmake, qtmultimedia, qtx11extras, alsaLib, libv4l, libXrandr
> +, ffmpeg
> +}:
> +
> +stdenv.mkDerivation rec {
> +
> +  version = "2.5.8-beta";

It is a release: https://github.com/vkohaupt/vokoscreen/releases/tag/2.5.8-beta
