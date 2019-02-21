From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Thu, 21 Feb 2019 21:12:01 +0000
Message-ID: <55998.rc259118512@nixpkgs.nixlore.dev>
In-Reply-To: <55998.patch.98c6d9d799bb@nixpkgs.nixlore.dev>
References: <55998@nixpkgs.nixlore.dev> <55998.patch.98c6d9d799bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55998#discussion_r259118512
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
> @@ -18,208 +18,156 @@ let
> [...]
>  
> -  ldcBuild = stdenv.mkDerivation rec {
> -    name = "ldcBuild-${version}";
> +in
>  
> -    enableParallelBuilding = true;
> +stdenv.mkDerivation rec {
> +  name = "ldcBuild-${version}";

```suggestion
  name = "ldc-${version}";
```
