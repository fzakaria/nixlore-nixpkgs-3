From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.algebraic-data-types: init at 0.1.1
Date: Sat, 21 Sep 2019 00:37:26 +0000
Message-ID: <69179.rc326838870@nixpkgs.nixlore.dev>
In-Reply-To: <69179.patch.0b990ec8c5bb@nixpkgs.nixlore.dev>
References: <69179@nixpkgs.nixlore.dev> <69179.patch.0b990ec8c5bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69179#discussion_r326838870
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/algebraic-data-types/default.nix b/pkgs/development/python-modules/algebraic-data-types/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    mypy
> +  ];
> +
> +  meta = with lib; {
> +    description = "Algebraic data types for Python";
> +    homepage = https://github.com/jspahrsummers/adt;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ uri-canva ];

@jspahrsummers Do you want to be a maintainer? :trollface:
