From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilyterm-git: init at 2017-01-06
Date: Tue, 07 Mar 2017 02:27:02 +0000
Message-ID: <23327.rc104575908@nixpkgs.nixlore.dev>
In-Reply-To: <23327.patch.b131ce283083@nixpkgs.nixlore.dev>
References: <23327@nixpkgs.nixlore.dev> <23327.patch.b131ce283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23327#discussion_r104575908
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

Why that whitespace?
