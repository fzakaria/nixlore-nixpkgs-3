From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mimesis: init at 3.3.0
Date: Sun, 09 Feb 2020 21:48:34 +0000
Message-ID: <79278.rc376818561@nixpkgs.nixlore.dev>
In-Reply-To: <79278.patch.92072d75c14f@nixpkgs.nixlore.dev>
References: <79278@nixpkgs.nixlore.dev> <79278.patch.92072d75c14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79278#discussion_r376818561
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mimesis/default.nix b/pkgs/development/python-modules/mimesis/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, pytest, pytest-flake8, pytest-isort, pytest-mock, pytz }:

```suggestion
{ lib, buildPythonPackage, fetchFromGitHub, isPy27, pytest, pytest-flake8, pytest-isort, pytest-mock, pytz }:
```
