From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Sat, 27 Oct 2018 13:00:18 +0000
Message-ID: <49158.rc228712235@nixpkgs.nixlore.dev>
In-Reply-To: <49158.patch.1f1bd5c8e805@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev> <49158.patch.1f1bd5c8e805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#discussion_r228712235
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -696,12 +696,16 @@ in {
> [...]
> +
>    aiohttp = callPackage ../development/python-modules/aiohttp { };
>  
>    aiohttp-cors = callPackage ../development/python-modules/aiohttp/cors.nix { };
>  
>    aiohttp-jinja2 = callPackage ../development/python-modules/aiohttp-jinja2 { };
>  
> +  aiohttp_remotes = callPackage ../development/python-modules/aiohttp_remotes { };

Please use `-`
