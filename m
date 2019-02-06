From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-logstash: init at 0.4.6
Date: Wed, 06 Feb 2019 23:57:32 +0000
Message-ID: <54975.rc254501345@nixpkgs.nixlore.dev>
In-Reply-To: <54975.patch.fedc7d09cd77@nixpkgs.nixlore.dev>
References: <54975@nixpkgs.nixlore.dev> <54975.patch.fedc7d09cd77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54975#discussion_r254501345
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-logstash/default.nix b/pkgs/development/python-modules/python-logstash/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, lib, buildPythonPackage, isPyPy, fetchPypi }:

```suggestion
{ stdenv, lib, buildPythonPackage, fetchPypi }:
```
