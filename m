From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: mark some broken stuff as broken (WIP)
Date: Mon, 07 Oct 2019 15:36:08 +0000
Message-ID: <70643.rc332090161@nixpkgs.nixlore.dev>
In-Reply-To: <70643.patch.d6e6ea6f8324@nixpkgs.nixlore.dev>
References: <70643@nixpkgs.nixlore.dev> <70643.patch.d6e6ea6f8324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70643#discussion_r332090161
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/qt-gstreamer/default.nix b/pkgs/development/libraries/gstreamer/qt-gstreamer/default.nix
> @@ -28,5 +28,6 @@ stdenv.mkDerivation rec {
>    meta = with stdenv.lib; {
>      platforms = platforms.linux;
>      license = licenses.lgpl21;
> +    broken = true;

another distro already retired this https://src.fedoraproject.org/rpms/qt-gstreamer/c/92c2d302cbb8637430bdff3662599600113c0e8c?branch=master :+1:
