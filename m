From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3packages.stytra: init at 0.8.26
Date: Sun, 15 Dec 2019 22:48:32 +0000
Message-ID: <72353.rc358012410@nixpkgs.nixlore.dev>
In-Reply-To: <72353.patch.021e581beb69@nixpkgs.nixlore.dev>
References: <72353@nixpkgs.nixlore.dev> <72353.patch.021e581beb69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72353#discussion_r358012410
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flammkuchen/default.nix b/pkgs/development/python-modules/flammkuchen/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, pkgs, buildPythonPackage, fetchPypi, isPy3k

```suggestion
{ lib, pkgs, buildPythonPackage, fetchPypi, isPy27
```

```
ache/nix-review/pr-72353/nixpkgs/lib/customisation.nix:121:8:
undefined variable 'isPy27' at /home/jon/.cache/nix-review/pr-72353/nixpkgs/pkgs/development/python-modules/flammkuchen/default.nix:27:22
```
