From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python: add geographiclib and update geopy
Date: Tue, 11 Dec 2018 14:56:19 +0000
Message-ID: <51839.rc240643217@nixpkgs.nixlore.dev>
In-Reply-To: <51839.patch.fe6a7c45a0e1@nixpkgs.nixlore.dev>
References: <51839@nixpkgs.nixlore.dev> <51839.patch.fe6a7c45a0e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51839#discussion_r240643217
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geographiclib/default.nix b/pkgs/development/python-modules/geographiclib/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +, fetchPypi
> +, isPy27
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "geographiclib";
> +  version = "1.49";
> +  disabled = false;

```suggestion
```
