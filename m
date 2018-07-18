From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: 1.24.0 -> 1.26.0
Date: Wed, 18 Jul 2018 00:07:42 +0000
Message-ID: <43681.rc203218534@nixpkgs.nixlore.dev>
In-Reply-To: <43681.rc203214428@nixpkgs.nixlore.dev>
References: <43681@nixpkgs.nixlore.dev> <43681.rc203214428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43681#discussion_r203218534
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18249,7 +18249,7 @@ with pkgs;
>    insync = callPackage ../applications/networking/insync { };
>  
>    lightdm = libsForQt5.callPackage ../applications/display-managers/lightdm {
> -    qt4 = null;
> +    qt4 = false;

done
