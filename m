From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fuzzywuzzy: init at 0.17.0
Date: Mon, 14 Jan 2019 16:15:46 +0000
Message-ID: <53955.rc247555861@nixpkgs.nixlore.dev>
In-Reply-To: <53955.patch.01e445e1f90a@nixpkgs.nixlore.dev>
References: <53955@nixpkgs.nixlore.dev> <53955.patch.01e445e1f90a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53955#discussion_r247555861
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fuzzywuzzy/default.nix b/pkgs/development/python-modules/fuzzywuzzy/default.nix
> @@ -0,0 +1,22 @@
> +{ lib , buildPythonPackage , fetchPypi, pycodestyle }:

```suggestion
{ lib, buildPythonPackage, fetchPypi, pycodestyle }:
```
