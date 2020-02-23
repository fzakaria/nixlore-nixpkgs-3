From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-libnotify-plus: init at 2018-05-30, as well as dependency
Date: Sun, 23 Feb 2020 16:44:49 +0000
Message-ID: <65426.rc383019834@nixpkgs.nixlore.dev>
In-Reply-To: <65426.patch.322fd187722d@nixpkgs.nixlore.dev>
References: <65426@nixpkgs.nixlore.dev> <65426.patch.322fd187722d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65426#discussion_r383019834
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-libnotify-plus/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-libnotify-plus/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, pidgin, glib, libnotify, purple-events, autoreconfHook, pkgconfig, intltool }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "purple-libnotify-plus";
> +  version = "2018-05-30";

Same here: Why not use https://github.com/sardemff7/purple-libnotify-plus/releases/tag/v2.99.1 ? It's only 7 commits behind `master`: https://github.com/sardemff7/purple-libnotify-plus/compare/v2.99.1...master
