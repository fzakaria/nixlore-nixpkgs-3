From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps: enable systemd support when available
Date: Thu, 19 Jul 2018 15:26:36 +0000
Message-ID: <43817.rc203770905@nixpkgs.nixlore.dev>
In-Reply-To: <43817.rc203769413@nixpkgs.nixlore.dev>
References: <43817@nixpkgs.nixlore.dev> <43817.rc203769413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43817#discussion_r203770905
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
> @@ -1,4 +1,6 @@
> -{ lib, stdenv, fetchurl, ncurses, pkgconfig }:
> +{ lib, stdenv, fetchurl, ncurses, pkgconfig
> +, systemd ? null

Done
