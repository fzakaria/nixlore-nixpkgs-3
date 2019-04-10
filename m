From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.papis: provide as a library too
Date: Wed, 10 Apr 2019 14:07:49 +0000
Message-ID: <59070.rc273979323@nixpkgs.nixlore.dev>
In-Reply-To: <59070.patch.9cb25a99f158@nixpkgs.nixlore.dev>
References: <59070@nixpkgs.nixlore.dev> <59070.patch.9cb25a99f158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59070#discussion_r273979323
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
> @@ -2,7 +2,7 @@
>  , python3, xdg_utils
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +python3.pkgs.buildPythonPackage rec {

```suggestion
buildPythonPackage rec {
```
