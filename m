From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.anonip: init at 1.0.0
Date: Thu, 11 Jul 2019 14:25:20 +0000
Message-ID: <64628.rc302571936@nixpkgs.nixlore.dev>
In-Reply-To: <64628.patch.fd7ee813b60a@nixpkgs.nixlore.dev>
References: <64628@nixpkgs.nixlore.dev> <64628.patch.fd7ee813b60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64628#discussion_r302571936
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anonip/default.nix b/pkgs/development/python-modules/anonip/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, buildPythonPackage, fetchPypi, python3 }:
> +
> +python3.pkgs.buildPythonPackage rec {

```suggestion
buildPythonPackage rec {
```
