From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mbed-ls: init at 1.6.2
Date: Mon, 14 Jan 2019 16:13:37 +0000
Message-ID: <53956.rc247554955@nixpkgs.nixlore.dev>
In-Reply-To: <53956.patch.bd3f74b3e6d3@nixpkgs.nixlore.dev>
References: <53956@nixpkgs.nixlore.dev> <53956.patch.bd3f74b3e6d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53956#discussion_r247554955
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2981,6 +2981,8 @@ in {
>  
>    maya = callPackage ../development/python-modules/maya { };
>  
> +  mbed-ls = callPackage ../development/python-modules/mbed-ls {  };

```suggestion
  mbed-ls = callPackage ../development/python-modules/mbed-ls { };
```
