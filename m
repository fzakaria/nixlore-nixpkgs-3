From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyext: 0.6 -> 0.8
Date: Sat, 09 Mar 2019 16:43:26 +0000
Message-ID: <57128.rc264005792@nixpkgs.nixlore.dev>
In-Reply-To: <57128.patch.e0b3eb075f98@nixpkgs.nixlore.dev>
References: <57128@nixpkgs.nixlore.dev> <57128.patch.e0b3eb075f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57128#discussion_r264005792
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyext/default.nix b/pkgs/development/python-modules/pyext/default.nix
> @@ -1,15 +1,20 @@
> -{ stdenv, buildPythonPackage, fetchPypi }:
> +{ stdenv, buildPythonPackage, fetchFromGitHub }:
>  
>  buildPythonPackage rec {
> -    name = pname + "-" + version;
> +    name = "${pname}-${version}";

```suggestion
```

Is done automatically.
