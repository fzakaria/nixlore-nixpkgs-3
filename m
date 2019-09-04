From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktorrent: 5.1.0 -> 5.1.2
Date: Wed, 04 Sep 2019 07:15:37 +0000
Message-ID: <68086.rc320605125@nixpkgs.nixlore.dev>
In-Reply-To: <68086.rc320594937@nixpkgs.nixlore.dev>
References: <68086@nixpkgs.nixlore.dev> <68086.rc320594937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68086#discussion_r320605125
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libktorrent/default.nix b/pkgs/development/libraries/libktorrent/default.nix
> @@ -4,14 +4,14 @@
> [...]
>  
>  let
> -    mainVersion = "5.1";
> +  mainVersion = "5.1.2";
>  
>  in stdenv.mkDerivation rec {
> -  name = "libktorrent-2.1";
> +  name = "libktorrent-2.1.1";

Done
