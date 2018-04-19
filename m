From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mixxx: 2.0.0 -> 2.1.0
Date: Thu, 19 Apr 2018 05:46:42 +0000
Message-ID: <39106.rc182638609@nixpkgs.nixlore.dev>
In-Reply-To: <39106.rc182636153@nixpkgs.nixlore.dev>
References: <39106@nixpkgs.nixlore.dev> <39106.rc182636153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39106#discussion_r182638609
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/vamp/default.nix b/pkgs/development/libraries/audio/vamp/default.nix
> @@ -1,16 +1,19 @@
> [...]
>  # plugins availible on sourceforge and http://www.vamp-plugins.org/download.html (various licenses)
>  
> -{ stdenv, fetchurl, pkgconfig, libsndfile }:
> +{ stdenv, fetchFromGitHub, pkgconfig, libsndfile }:
>  
>  rec {
>  
>    vampSDK = stdenv.mkDerivation {

 I'm sorry, I don't get what you are saying here.
