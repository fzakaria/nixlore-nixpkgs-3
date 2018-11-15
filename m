From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.6.1 -> 0.6.2
Date: Thu, 15 Nov 2018 16:22:15 +0000
Message-ID: <50408.rc233912365@nixpkgs.nixlore.dev>
In-Reply-To: <50408.rc233910682@nixpkgs.nixlore.dev>
References: <50408@nixpkgs.nixlore.dev> <50408.rc233910682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50408#discussion_r233912365
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/bare.nix b/pkgs/applications/networking/instant-messengers/rambox/bare.nix
> @@ -3,13 +3,13 @@
>  
>  stdenv.mkDerivation rec {
>    name = "rambox-bare-${version}";
> -  version = "0.6.1";
> +  version = "0.6.2";
>  
>    src = fetchFromGitHub {
>      owner = "saenzramiro";

fixed
