From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yokadi: init at 1.1.1
Date: Mon, 12 Feb 2018 17:51:40 +0000
Message-ID: <34900.rc167634691@nixpkgs.nixlore.dev>
In-Reply-To: <34900.patch.0601c4e87231@nixpkgs.nixlore.dev>
References: <34900@nixpkgs.nixlore.dev> <34900.patch.0601c4e87231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34900#discussion_r167634691
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18200,6 +18200,8 @@ with pkgs;
>  
>    inherit (gnome3) yelp;
>  
> +  yokadi = callPackage ../applications/misc/yokadi {};

`python3Packages.callPackage`
