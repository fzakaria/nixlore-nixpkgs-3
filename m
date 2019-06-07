From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-flask: init at 0.15.0
Date: Fri, 07 Jun 2019 17:43:20 +0000
Message-ID: <62665.rc291690158@nixpkgs.nixlore.dev>
In-Reply-To: <62665.patch.e2b348defe4b@nixpkgs.nixlore.dev>
References: <62665@nixpkgs.nixlore.dev> <62665.patch.e2b348defe4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62665#discussion_r291690158
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-flask/default.nix b/pkgs/development/python-modules/pytest-flask/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ setuptools_scm ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/pytest-dev/pytest-flask/";
> +    license = licenses.mit;
> +    description = "A set of py.test fixtures to test Flask applications.";

```suggestion
    description = "A set of py.test fixtures to test Flask applications";
```
