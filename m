From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove torch and related packages
Date: Sat, 28 Mar 2020 02:35:56 +0000
Message-ID: <83568.rc399608616@nixpkgs.nixlore.dev>
In-Reply-To: <83568.patch.698ec44e741e@nixpkgs.nixlore.dev>
References: <83568@nixpkgs.nixlore.dev> <83568.patch.698ec44e741e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83568#discussion_r399608616
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23714,7 +23699,7 @@ in
>    multimc = libsForQt5.callPackage ../games/multimc { };
>  
>    inherit (callPackages ../games/minetest {
> -	inherit (darwin) libiconv;
> +    inherit (darwin) libiconv;

Unrelated change, my `emacs` replaced the tab character someone inserted into this file with the correct number of spaces.
