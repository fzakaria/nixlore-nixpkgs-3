From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 21:44:17 +0000
Message-ID: <71095.rc334298408@nixpkgs.nixlore.dev>
In-Reply-To: <71095.r301068728@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.r301068728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334298408
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gcr/default.nix b/pkgs/desktops/gnome-3/core/gcr/default.nix
> @@ -0,0 +1,47 @@
> +{ stdenv, fetchurl, pkgconfig, intltool, gnupg, p11-kit, glib

This file has been moved to libraries.
