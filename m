From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] way-cooler: Remove
Date: Fri, 17 Jan 2020 18:47:37 +0000
Message-ID: <77690.rc368082514@nixpkgs.nixlore.dev>
In-Reply-To: <77690.patch.29bb16a9cd00@nixpkgs.nixlore.dev>
References: <77690@nixpkgs.nixlore.dev> <77690.patch.29bb16a9cd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77690#discussion_r368082514
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21994,7 +21994,8 @@ in
>      pythonPackages = python3Packages;
>    };
>  
> -  way-cooler = callPackage ../applications/window-managers/way-cooler {};
> +  way-cooler = throw ("Project abandoned by its author: " +

```suggestion
  way-cooler = throw ("way-cooler is abandoned by its author: " +
```

else this message just confuses people
