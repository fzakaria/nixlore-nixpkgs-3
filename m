From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.picos: init at 1.2.0
Date: Sun, 21 Jul 2019 21:34:03 +0000
Message-ID: <64529.rc305637060@nixpkgs.nixlore.dev>
In-Reply-To: <64529.rc301691896@nixpkgs.nixlore.dev>
References: <64529@nixpkgs.nixlore.dev> <64529.rc301691896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64529#discussion_r305637060
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/picos/default.nix b/pkgs/development/python-modules/picos/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "User friendly Python API to several conic and integer programming solvers, very much like YALMIP or CVX under MATLAB";
> +    homepage = https://gitlab.com/picos-api/picos;
> +    license = licenses.gplv3;

Yeah, it'd be nicer to have just a single commit.
If you want to keep him, you can add him like [this](https://help.github.com/en/articles/creating-a-commit-with-multiple-authors).
