From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add flexmock, sqlalchemy-utils, pgpy, and py-gfm
Date: Fri, 16 Nov 2018 13:13:56 +0000
Message-ID: <50328.rc234199054@nixpkgs.nixlore.dev>
In-Reply-To: <50328.patch.23dd4d33d707@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev> <50328.patch.23dd4d33d707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328#discussion_r234199054
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  buildInputs = [ cryptography pyasn1 six singledispatch ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/SecurityInnovation/PGPy;
> +    description = "PGPy is a Python (2 and 3) library for implementing Pretty Good Privacy into Python programs, conforming to the OpenPGP specification per RFC 4880.";
> +    license = licenses.bsd3;
> +  };

`maintainers`?
