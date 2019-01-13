From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyment: init at 0.3.3
Date: Sun, 13 Jan 2019 03:42:56 +0000
Message-ID: <53830.rc247333108@nixpkgs.nixlore.dev>
In-Reply-To: <53830.patch.94de11a8e85c@nixpkgs.nixlore.dev>
References: <53830@nixpkgs.nixlore.dev> <53830.patch.94de11a8e85c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53830#discussion_r247333108
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyment/default.nix b/pkgs/development/python-modules/pyment/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, buildPythonPackage, fetchPypi }:

```suggestion
{ lib, buildPythonPackage, fetchPypi }:
```

Isn't used in here.
