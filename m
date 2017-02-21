From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Hiawatha: Init at 10.5
Date: Tue, 21 Feb 2017 10:07:52 +0000
Message-ID: <22916.rc102171399@nixpkgs.nixlore.dev>
In-Reply-To: <22916.patch.3409165b9704@nixpkgs.nixlore.dev>
References: <22916@nixpkgs.nixlore.dev> <22916.patch.3409165b9704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22916#discussion_r102171399
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13738,6 +13738,8 @@ with pkgs;
>  
>    hexedit = callPackage ../applications/editors/hexedit { };
>  
> +  hiawatha = callPackage ../servers/http/hiawatha { };

Could you move this to the "### SERVERS" section instead, please: 
https://github.com/ndowens/nixpkgs/blob/eb232b63ee6b6bb5d2b437694afa0ad1f2617c33/pkgs/top-level/all-packages.nix#L10239
After hbase:
https://github.com/ndowens/nixpkgs/blob/eb232b63ee6b6bb5d2b437694afa0ad1f2617c33/pkgs/top-level/all-packages.nix#L10410
Thanks!
