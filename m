From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: add protobuf for chromecast support!
Date: Wed, 02 Jan 2019 09:45:37 +0000
Message-ID: <53184.rc244692732@nixpkgs.nixlore.dev>
In-Reply-To: <53184.patch.ec451b5dc1a3@nixpkgs.nixlore.dev>
References: <53184@nixpkgs.nixlore.dev> <53184.patch.ec451b5dc1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53184#discussion_r244692732
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -39,7 +40,7 @@ stdenv.mkDerivation rec {
>      libkate libtiger libv4l samba liboggz libass libdvbpsi libva
>      xorg.xlibsWrapper xorg.libXv xorg.libXvMC xorg.libXpm xorg.xcbutilkeysyms
>      libdc1394 libraw1394 libopus libebml libmatroska libvdpau libsamplerate
> -    fluidsynth wayland wayland-protocols
> +    fluidsynth wayland wayland-protocols protobuf

`nativeBuildInputs` maybe because protoc is executed at build time?
