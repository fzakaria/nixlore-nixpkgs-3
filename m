From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] djangorestframework-jwt: init at 1.11.0
Date: Sun, 13 Jan 2019 13:48:53 +0000
Message-ID: <53698.rc247347514@nixpkgs.nixlore.dev>
In-Reply-To: <53698.patch.9cc1be5e77c9@nixpkgs.nixlore.dev>
References: <53698@nixpkgs.nixlore.dev> <53698.patch.9cc1be5e77c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53698#discussion_r247347514
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework-jwt/default.nix b/pkgs/development/python-modules/djangorestframework-jwt/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, buildPythonPackage
> +, tox
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "djangorestframework-jwt";
> +  version = "1.11.0";
> +  name = "${pname}-${version}";

```suggestion
```
