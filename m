From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-icons-ttf: init at 3.0.1
Date: Fri, 04 Aug 2017 06:22:00 +0000
Message-ID: <27863.rc131319163@nixpkgs.nixlore.dev>
In-Reply-To: <27863.patch.5bf36ca473ad@nixpkgs.nixlore.dev>
References: <27863@nixpkgs.nixlore.dev> <27863.patch.5bf36ca473ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27863#discussion_r131319163
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13034,6 +13034,8 @@ with pkgs;
>  
>    man-pages = callPackage ../data/documentation/man-pages { };
>  
> +  material-icons-ttf = callPackage ../data/fonts/material-icons-ttf { };

I would drop the ttf suffix here
