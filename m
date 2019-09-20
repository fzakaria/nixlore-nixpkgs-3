From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faudio, wine, vkd3d: add faudio 19.10 and vkd3d 1.1 to wine
Date: Fri, 20 Sep 2019 10:25:20 +0000
Message-ID: <68952.rc326567482@nixpkgs.nixlore.dev>
In-Reply-To: <68952.rc326307462@nixpkgs.nixlore.dev>
References: <68952@nixpkgs.nixlore.dev> <68952.rc326307462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68952#discussion_r326567482
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24469,6 +24471,8 @@ in
>      wineRelease = "staging";
>    });
>  
> +  vkd3d = callPackage ../misc/emulators/wine/vkd3d.nix {};

Faudio is used (and made for) for FNA, a reimplementation of XNA.
