From: "pandaman64" <pandaman64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python: qiskit: 0.6.1 -> 0.7.3
Date: Thu, 21 Feb 2019 05:00:19 +0000
Message-ID: <56078.rc258780195@nixpkgs.nixlore.dev>
In-Reply-To: <56078.rc258455621@nixpkgs.nixlore.dev>
References: <56078@nixpkgs.nixlore.dev> <56078.rc258455621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56078#discussion_r258780195
X-GitHub-Login: pandaman64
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

added me as a maintainer
