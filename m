From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python CAN support
Date: Wed, 31 Jan 2018 23:13:06 +0000
Message-ID: <34473.rc165217263@nixpkgs.nixlore.dev>
In-Reply-To: <34473.patch.305ed7e50bd2@nixpkgs.nixlore.dev>
References: <34473@nixpkgs.nixlore.dev> <34473.patch.305ed7e50bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34473#discussion_r165217263
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2012,6 +2012,83 @@ in {
> [...]
> +      license = licenses.lgpl3;
> +      maintainers = with maintainers; [ sorki ];
> +    };
> +  };
> +
> +  canmatrix = buildPythonPackage rec {
> +    rev = "0.6";
> +    name = "canmatrix-${rev}";

See above.
