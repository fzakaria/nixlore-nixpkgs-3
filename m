From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyext: 0.6 -> 0.8
Date: Sat, 09 Mar 2019 16:44:23 +0000
Message-ID: <57128.rc264005875@nixpkgs.nixlore.dev>
In-Reply-To: <57128.patch.e0b3eb075f98@nixpkgs.nixlore.dev>
References: <57128@nixpkgs.nixlore.dev> <57128.patch.e0b3eb075f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57128#discussion_r264005875
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyext/default.nix b/pkgs/development/python-modules/pyext/default.nix
> @@ -1,15 +1,20 @@
> [...]
> +      sha256 = "16km897ng6lgjs39hv83xragdxh0mhyw6ds0qkm21cyci1k5m1vm";
>      };
>  
> +    # Has no test suite
> +    doCheck = false;
> +
>      meta = with stdenv.lib; {
>        description = "Simple Python extensions.";

```suggestion
      description = "Simple Python extensions";
```
