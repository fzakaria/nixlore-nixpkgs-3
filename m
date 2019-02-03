From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: init at 0.4.0
Date: Sun, 03 Feb 2019 22:43:27 +0000
Message-ID: <54627.rc253323568@nixpkgs.nixlore.dev>
In-Reply-To: <54627.rc253090650@nixpkgs.nixlore.dev>
References: <54627@nixpkgs.nixlore.dev> <54627.rc253090650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54627#discussion_r253323568
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, fetchFromGitHub, meson, pkgconfig, ninja
> +, wayland, wlroots, gtkmm3, libinput, libsigcxx, jsoncpp, fmt
> +, traySupport  ? true,  libdbusmenu-gtk3
> +, pulseSupport ? false, libpulseaudio
> +, nlSupport    ? true,  libnl
> +, swaySupport  ? false, sway-beta

According to ```nix path-info -S ...```, this would change the size from 287,863,928 to 294,567,016.
