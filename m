From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deeptools: init at 3.3.1
Date: Sun, 27 Oct 2019 18:28:35 +0000
Message-ID: <70995.rc339356765@nixpkgs.nixlore.dev>
In-Reply-To: <70995.patch.97d4cd148729@nixpkgs.nixlore.dev>
References: <70995@nixpkgs.nixlore.dev> <70995.patch.97d4cd148729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70995#discussion_r339356765
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybigwig/default.nix b/pkgs/development/python-modules/pybigwig/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pytest
> +, numpy
> +, zlib
> +}:

```suggestion
}:

```
