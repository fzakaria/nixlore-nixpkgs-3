From: "arcadio" <arcadio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: init at 2.5.3a
Date: Tue, 23 Jan 2018 18:48:26 +0000
Message-ID: <34156.rc163339819@nixpkgs.nixlore.dev>
In-Reply-To: <34156.rc163107345@nixpkgs.nixlore.dev>
References: <34156@nixpkgs.nixlore.dev> <34156.rc163107345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34156#discussion_r163339819
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18962,6 +18962,8 @@ with pkgs;
>  
>    snpeff = callPackage ../applications/science/biology/snpeff/default.nix { };
>  
> +  star = callPackage ../applications/science/biology/star/default.nix { };

Done. Some packages in all-packages do explicitly specify this. I will try to clean them up, at least for the `science` section sometime.
