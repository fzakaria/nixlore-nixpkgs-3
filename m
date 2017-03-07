From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilyterm-git: init at 2017-01-06
Date: Tue, 07 Mar 2017 13:30:33 +0000
Message-ID: <23327.rc104665032@nixpkgs.nixlore.dev>
In-Reply-To: <23327.rc104575908@nixpkgs.nixlore.dev>
References: <23327@nixpkgs.nixlore.dev> <23327.rc104575908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23327#discussion_r104665032
X-GitHub-Login: Profpatsch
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

To separate the the “manual” arguments from the “automatic” ones (i.e. included by callPackage by default).
