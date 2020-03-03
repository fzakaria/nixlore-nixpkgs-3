From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howard-hinnant-date: allow access to zoneinfo
Date: Tue, 03 Mar 2020 06:45:44 +0000
Message-ID: <81594.rc386825326@nixpkgs.nixlore.dev>
In-Reply-To: <81594.r367733924@nixpkgs.nixlore.dev>
References: <81594@nixpkgs.nixlore.dev> <81594.r367733924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81594#discussion_r386825326
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchFromGitHub, meson, pkgconfig, ninja, wrapGAppsHook
>  , wayland, wlroots, gtkmm3, libinput, libsigcxx, jsoncpp, fmt, scdoc, spdlog, gtk-layer-shell
> -, howard-hinnant-date, cmake
> +, howard-hinnant-date, tzdata, cmake

No need for tzdata here
