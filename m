From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pagmo2, pythonPackages.pygmo fixes
Date: Fri, 14 Dec 2018 17:20:56 +0000
Message-ID: <51959.rc241829247@nixpkgs.nixlore.dev>
In-Reply-To: <51959.patch.66a6445f6671@nixpkgs.nixlore.dev>
References: <51959@nixpkgs.nixlore.dev> <51959.patch.66a6445f6671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51959#discussion_r241829247
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ase/default.nix b/pkgs/development/python-modules/ase/default.nix
> @@ -10,12 +10,12 @@
>  }:
>  
>  buildPythonPackage rec {
> -  version = "3.16.2";
> +  version = "3.17.0";
>    pname = "ase";
>  
>    src = fetchurl {

```suggestion
  src = fetchFromGitLab {
```
