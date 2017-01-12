From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [wip] Add pyobjc to nixpkgs
Date: Thu, 12 Jan 2017 08:39:16 +0000
Message-ID: <21829.rc95743676@nixpkgs.nixlore.dev>
In-Reply-To: <21829.patch.28e7f556ce22@nixpkgs.nixlore.dev>
References: <21829@nixpkgs.nixlore.dev> <21829.patch.28e7f556ce22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21829#discussion_r95743676
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14496,6 +14529,25 @@ in {
> [...]
> +    name = "modulegraph-0.13";
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/m/modulegraph/${name}.tar.gz";
> +      sha256 = "1fp58318n7rabxakis5cw4z2lcyimsp167hlfl6y0mvf7zx8dxai";
> +    };
> +
> +    doCheck = false;

can you add a reason why you disable tests
