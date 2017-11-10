From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdcv: 0.4.2 -> 0.5.2
Date: Fri, 10 Nov 2017 18:42:04 +0000
Message-ID: <31493.rc150308764@nixpkgs.nixlore.dev>
In-Reply-To: <31493.patch.46336b6961b7@nixpkgs.nixlore.dev>
References: <31493@nixpkgs.nixlore.dev> <31493.patch.46336b6961b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31493#discussion_r150308764
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sdcv/default.nix b/pkgs/applications/misc/sdcv/default.nix
> @@ -1,7 +1,9 @@
> -{ stdenv, fetchurl, pkgconfig, glib, gettext }:
> +{ stdenv, fetchurl, pkgconfig, glib, gettext, fetchFromGitHub, cmake,

`fetchFromGitHub` should replace `fetchurl` since you are not using the latter anymore
