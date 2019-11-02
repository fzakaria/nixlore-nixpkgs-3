From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veracrypt: 1.23-Hotfix-2 -> 1.24-Hotfix1
Date: Sat, 02 Nov 2019 09:37:59 +0000
Message-ID: <72409.rc341804950@nixpkgs.nixlore.dev>
In-Reply-To: <72409.rc341785637@nixpkgs.nixlore.dev>
References: <72409@nixpkgs.nixlore.dev> <72409.rc341785637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72409#discussion_r341804950
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/veracrypt/default.nix b/pkgs/applications/misc/veracrypt/default.nix
> @@ -4,12 +4,12 @@ with stdenv.lib;
>  
>  stdenv.mkDerivation rec {
>    pname = "veracrypt";
> -  version = "1.23";
> -  minorVersion = "-Hotfix-2";
> +  version = "1.24";
> +  hotfix = "-Hotfix1";

Addressed in cffaa114cac2a2d0e448d8ef81041b4f644903cf
