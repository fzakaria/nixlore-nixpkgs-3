From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: init at 4.2.0
Date: Thu, 23 Feb 2017 23:31:13 +0000
Message-ID: <22770.rc102846381@nixpkgs.nixlore.dev>
In-Reply-To: <22770.patch.cbe765043f2c@nixpkgs.nixlore.dev>
References: <22770@nixpkgs.nixlore.dev> <22770.patch.cbe765043f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22770#discussion_r102846381
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13207,6 +13207,8 @@ with pkgs;
>  
>    fbreader = callPackage ../applications/misc/fbreader { };
>  
> +  fdr = callPackage ../applications/science/programming/fdr { };
> +

```fdr = qt57.callPackage ../applications/science/programming/fdr { };```
