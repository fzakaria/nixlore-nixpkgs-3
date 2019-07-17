From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.monkeyhex: init at 1.7.1
Date: Wed, 17 Jul 2019 20:56:37 +0000
Message-ID: <64998.rc304637591@nixpkgs.nixlore.dev>
In-Reply-To: <64998.patch.dc73e2dd2498@nixpkgs.nixlore.dev>
References: <64998@nixpkgs.nixlore.dev> <64998.patch.dc73e2dd2498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64998#discussion_r304637591
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monkeyhex/default.nix b/pkgs/development/python-modules/monkeyhex/default.nix
> @@ -0,0 +1,24 @@
> +{ buildPythonPackage
> +, fetchPypi
> +, future
> +, pkgs

```suggestion
, lib
```
