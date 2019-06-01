From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.applicationinsights: init at 0.11.9
Date: Sat, 01 Jun 2019 01:15:17 +0000
Message-ID: <62163.rc289586407@nixpkgs.nixlore.dev>
In-Reply-To: <62163.patch.866026db1e37@nixpkgs.nixlore.dev>
References: <62163@nixpkgs.nixlore.dev> <62163.patch.866026db1e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62163#discussion_r289586407
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/portalocker/default.nix b/pkgs/development/python-modules/portalocker/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    pytest
> +    pytestcov
> +    pytest-flakes
> +    pytestpep8
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Portalocker is a library to provide an easy API to file locking.";

```suggestion
    description = "A library to provide an easy API to file locking";
```
