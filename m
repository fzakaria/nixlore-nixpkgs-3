From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hyperterm: 0.7.6 -> (Hyper) 0.8.3
Date: Sat, 22 Oct 2016 20:08:50 +0000
Message-ID: <19782.rc84584368@nixpkgs.nixlore.dev>
In-Reply-To: <19782.patch.71b92ecfea0c@nixpkgs.nixlore.dev>
References: <19782@nixpkgs.nixlore.dev> <19782.patch.71b92ecfea0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19782#discussion_r84584368
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13207,7 +13207,9 @@ in
>  
>    hydrogen = callPackage ../applications/audio/hydrogen { };
>  
> -  hyperterm = callPackage ../applications/misc/hyperterm { inherit (gnome2) GConf; };
> +  hyper = callPackage ../applications/misc/hyper { inherit (gnome2) GConf; };
> +

No need for a newline here, as `hyperterm` is an alias for `hyper`.
