From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Mon, 02 Mar 2020 09:13:59 +0000
Message-ID: <80812.rc386271026@nixpkgs.nixlore.dev>
In-Reply-To: <80812.rc386150663@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.rc386150663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r386271026
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/default.nix b/pkgs/tools/networking/connman/default.nix
> @@ -84,8 +84,10 @@ stdenv.mkDerivation rec {
>    ;
>  
>    # fix invalid path to 'file'
> -  preConfigure = ''
> +  patchPhase = ''

Fixed.
