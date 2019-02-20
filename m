From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python: qiskit: 0.6.1 -> 0.7.3
Date: Wed, 20 Feb 2019 12:18:53 +0000
Message-ID: <56078.rc258455621@nixpkgs.nixlore.dev>
In-Reply-To: <56078.patch.99221c901cee@nixpkgs.nixlore.dev>
References: <56078@nixpkgs.nixlore.dev> <56078.patch.99221c901cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56078#discussion_r258455621
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marshmallow-polyfield/default.nix b/pkgs/development/python-modules/marshmallow-polyfield/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    tox
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/Bachmann1234/marshmallow-polyfield";
> +    description = "An extension to marshmallow to allow for polymorphic fields";
> +    license = lib.licenses.asl20;
> +  };

No `maintainers`?
