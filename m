From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.compiledb: init at 0.10.1 + dependencies
Date: Sun, 29 Dec 2019 20:44:09 +0000
Message-ID: <76654.rc361871187@nixpkgs.nixlore.dev>
In-Reply-To: <76654.rc361867648@nixpkgs.nixlore.dev>
References: <76654@nixpkgs.nixlore.dev> <76654.rc361867648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76654#discussion_r361871187
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6636,6 +6636,12 @@ in {
>  
>    uvicorn = callPackage ../development/python-modules/uvicorn { };
>  
> +  compiledb = callPackage ../development/python-modules/compiledb { };

It is "somewhat" sorted. We're basically trying to not make it any worse. I think eventually `nixpkgs-fmt` will be able to help us here.
