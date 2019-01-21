From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 15:21:49 +0000
Message-ID: <54425.rc249489078@nixpkgs.nixlore.dev>
In-Reply-To: <54425.patch.cd878d09d9de@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.patch.cd878d09d9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249489078
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    singledispatch
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/SecurityInnovation/PGPy;
> +    description = "Pretty Good Privacy for Python 2 and 3.";

No period: https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
