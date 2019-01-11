From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 11 Jan 2019 06:32:20 +0000
Message-ID: <53782.rc247014134@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.2c78b87f5eb4@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.2c78b87f5eb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r247014134
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pprintpp/default.nix b/pkgs/development/python-modules/pprintpp/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonPackage, fetchPypi, nose, parameterized }:

```suggestion
{ lib, buildPythonPackage, fetchPypi, python, nose, parameterized }:
```

for `${python.interpreter}`
