From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwd: 0.12 -> 0.14
Date: Wed, 23 Jan 2019 23:30:37 +0000
Message-ID: <54125.rc250414523@nixpkgs.nixlore.dev>
In-Reply-To: <54125.rc248559404@nixpkgs.nixlore.dev>
References: <54125@nixpkgs.nixlore.dev> <54125.rc248559404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54125#discussion_r250414523
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iwd/default.nix b/pkgs/os-specific/linux/iwd/default.nix
> @@ -32,9 +32,6 @@ in stdenv.mkDerivation rec {
> [...]
>    ];
>  
> -  # Enable when it works again
> -  enableParallelBuilding = false;
> -
>    configureFlags = [
>      "--with-dbus-datadir=$(out)/etc/"
>      "--with-dbus-busdir=$(out)/usr/share/dbus-1/system-services/"

Also maybe use `placeholder`.
