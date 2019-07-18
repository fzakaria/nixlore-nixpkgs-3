From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] pythonPackages.apache-airflow: init at 1.10.3
Date: Thu, 18 Jul 2019 19:13:56 +0000
Message-ID: <65026.rc305074348@nixpkgs.nixlore.dev>
In-Reply-To: <65026.patch.907fe9c6eb76@nixpkgs.nixlore.dev>
References: <65026@nixpkgs.nixlore.dev> <65026.patch.907fe9c6eb76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65026#discussion_r305074348
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -0,0 +1,528 @@
> [...]
> +, typing
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "apache-airflow";
> +  version = "1.10.3";
> +
> +  disabled = ; # requires python version >=2.7,!=3.0.*,!=3.1.*,!=3.2.*,!=3.3.*,!=3.4.*

only python27,35,36,37 are on nix, which are the exact bounds.
```suggestion
```
