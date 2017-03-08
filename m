From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilyterm-git: init at 2017-01-06
Date: Wed, 08 Mar 2017 09:44:33 +0000
Message-ID: <23327.rc104879335@nixpkgs.nixlore.dev>
In-Reply-To: <23327.rc104575908@nixpkgs.nixlore.dev>
References: <23327@nixpkgs.nixlore.dev> <23327.rc104575908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23327#discussion_r104879335
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lilyterm/default.nix b/pkgs/applications/misc/lilyterm/default.nix
> @@ -1,17 +1,39 @@
> -{ stdenv, fetchurl
> +{ stdenv, fetchurl, fetchFromGitHub
>  , pkgconfig
>  , autoconf, automake, intltool, gettext
> -, gtk, vte }:
> +, gtk, vte

OK!
