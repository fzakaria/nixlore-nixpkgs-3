From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.z3-solver: init at 4.8.5.0
Date: Tue, 10 Sep 2019 17:24:38 +0000
Message-ID: <68430.rc322868388@nixpkgs.nixlore.dev>
In-Reply-To: <68430.patch.e9c4c67f6138@nixpkgs.nixlore.dev>
References: <68430@nixpkgs.nixlore.dev> <68430.patch.e9c4c67f6138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68430#discussion_r322868388
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/z3-solver/default.nix b/pkgs/development/python-modules/z3-solver/default.nix
> @@ -0,0 +1,28 @@
> +{ buildPythonPackage
> +, fetchPypi
> +, pkgs

```suggestion
, lib
```
