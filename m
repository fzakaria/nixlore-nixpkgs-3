From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkchromecast: init at 5872a246
Date: Thu, 11 Apr 2019 05:59:48 +0000
Message-ID: <59280.rc274267617@nixpkgs.nixlore.dev>
In-Reply-To: <59280.patch.49077f1a7588@nixpkgs.nixlore.dev>
References: <59280@nixpkgs.nixlore.dev> <59280.patch.49077f1a7588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59280#discussion_r274267617
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mkchromecast/default.nix b/pkgs/applications/misc/mkchromecast/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchFromGitHub, buildPythonApplication, pulseaudio
> +, PyChromecast, psutil, mutagen, flask, pyqt5, netifaces, requests, soco
> +, vorbis-tools, sox, lame, flac, faac, ffmpeg }:
> +buildPythonApplication rec {
> +  pname = "mkchromecast";
> +  version = "5872a246f0610b74fc2b197eb02dc91b96fb68cc";

Should be something human readable, like "unstable-2011-12-31" (change the date to the commit date of course)
