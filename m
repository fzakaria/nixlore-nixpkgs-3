From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweet: init at 1.10.5
Date: Sun, 08 Dec 2019 18:32:34 +0000
Message-ID: <74966.rc355205389@nixpkgs.nixlore.dev>
In-Reply-To: <74966.patch.4c8ffa4e8f25@nixpkgs.nixlore.dev>
References: <74966@nixpkgs.nixlore.dev> <74966.patch.4c8ffa4e8f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74966#discussion_r355205389
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17556,7 +17556,7 @@ in
>    shaderc = callPackage ../development/compilers/shaderc { };
>  
>    shades-of-gray-theme = callPackage ../data/themes/shades-of-gray { };
> -
> +  sweet = callPackage ../data/themes/sweet { };

please add spaces
```suggestion

  sweet = callPackage ../data/themes/sweet { };
  
```
