From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 18.0.3 -> 18.1.2
Date: Tue, 26 Jun 2018 09:51:19 +0000
Message-ID: <42467.rc198082148@nixpkgs.nixlore.dev>
In-Reply-To: <42467.rc197933450@nixpkgs.nixlore.dev>
References: <42467@nixpkgs.nixlore.dev> <42467.rc197933450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42467#discussion_r198082148
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -2,7 +2,7 @@
>  , pkgconfig, intltool, autoreconfHook, substituteAll
>  , file, expat, libdrm, xorg, wayland, wayland-protocols, openssl
>  , llvmPackages, libffi, libomxil-bellagio, libva-minimal
> -, libelf, libvdpau, valgrind-light, python2
> +, libelf, libvdpau, valgrind-light, python2, python27Packages

You can reference packages like this:  `python2.pkgs.Mako`.
