From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: Init at 0.6.2b
Date: Sat, 07 Jul 2018 16:09:19 +0000
Message-ID: <42679.rc200816171@nixpkgs.nixlore.dev>
In-Reply-To: <42679.patch.6878c20af9d5@nixpkgs.nixlore.dev>
References: <42679@nixpkgs.nixlore.dev> <42679.patch.6878c20af9d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42679#discussion_r200816171
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -0,0 +1,82 @@
> +{ stdenv, fetchFromGitHub, fetchurl, pkgconfig
> +, alsaLib, curl, glew, glfw, gtk2-x11, jansson, libjack2, libXext, libXi
> +, libzip, rtaudio, rtmidi, speex }:
> +
> +let
> +  # We need newer versions for some of the dependencies. They are normally

Have you tried using the existing versions in nixpkgs? It would be preferable for those to be used if possible.
