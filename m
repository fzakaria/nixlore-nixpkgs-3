From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pijul: 0.10.0 -> 0.11.0
Date: Wed, 21 Nov 2018 22:19:55 +0000
Message-ID: <50870.rc235554405@nixpkgs.nixlore.dev>
In-Reply-To: <50870.rc235522966@nixpkgs.nixlore.dev>
References: <50870@nixpkgs.nixlore.dev> <50870.rc235522966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50870#discussion_r235554405
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -4,17 +4,13 @@ with rustPlatform;
> [...]
>    name = "pijul-${version}";
> -  version = "0.10.0";
> +  version = "0.11.0";
>  
>    src = fetchurl {
>      url = "https://pijul.org/releases/${name}.tar.gz";
> -    sha256 = "1lkipcp83rfsj9yqddvb46dmqdf2ch9njwvjv8f3g91rmfjcngys";
> +    sha256 = "e60793ab124e9054c1d5509698acbae507ebb2fab5364d964067bc9ae8b6b5e5";

@RohanHart 
If you want.

You can use ` nix-hash --to-base32 --type sha256`.
