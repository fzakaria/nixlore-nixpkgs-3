From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deeptools: init at 3.3.1
Date: Sat, 19 Oct 2019 02:39:20 +0000
Message-ID: <70995.rc336718961@nixpkgs.nixlore.dev>
In-Reply-To: <70995.patch.d4fe16b92507@nixpkgs.nixlore.dev>
References: <70995@nixpkgs.nixlore.dev> <70995.patch.d4fe16b92507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70995#discussion_r336718961
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py2bit/default.nix b/pkgs/development/python-modules/py2bit/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +

```suggestion
```
