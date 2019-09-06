From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch my qt packages to qt-specific mkDerivation
Date: Fri, 06 Sep 2019 07:41:37 +0000
Message-ID: <68144.rc321611972@nixpkgs.nixlore.dev>
In-Reply-To: <68144.rc321527784@nixpkgs.nixlore.dev>
References: <68144@nixpkgs.nixlore.dev> <68144.rc321527784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68144#discussion_r321611972
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sfxr-qt/default.nix b/pkgs/applications/audio/sfxr-qt/default.nix
> @@ -1,11 +1,13 @@
> -{ stdenv, fetchFromGitHub
> +{ lib
> +, mkDerivation
> +, fetchFromGitHub
>  , cmake
>  , qtbase, qtquickcontrols2

Done
