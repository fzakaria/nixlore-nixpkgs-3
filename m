From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.compiledb: init at 0.10.1 + dependencies
Date: Sun, 29 Dec 2019 19:22:01 +0000
Message-ID: <76654.rc361867616@nixpkgs.nixlore.dev>
In-Reply-To: <76654.patch.5464baf75333@nixpkgs.nixlore.dev>
References: <76654@nixpkgs.nixlore.dev> <76654.patch.5464baf75333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76654#discussion_r361867616
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shutilwhich/default.nix b/pkgs/development/python-modules/shutilwhich/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "911704e37d31d1e09b3b47c87a52079ce0efac71";
> +    sha256 = "05fwcjn86w8wprck04iv1zccfi39skdf0lhwpb4b9gpvklyc9mj0";
> +  };
> +
> +  checkInputs = [ pytest ];
> +
> +  checkPhase = ''
> +    py.test -rs

```suggestion
    pytest -rs
```
