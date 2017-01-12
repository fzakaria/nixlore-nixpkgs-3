From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [wip] Add pyobjc to nixpkgs
Date: Thu, 12 Jan 2017 08:39:22 +0000
Message-ID: <21829.rc95743683@nixpkgs.nixlore.dev>
In-Reply-To: <21829.patch.28e7f556ce22@nixpkgs.nixlore.dev>
References: <21829@nixpkgs.nixlore.dev> <21829.patch.28e7f556ce22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21829#discussion_r95743683
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -19375,6 +19427,27 @@ in {
> [...]
> +    name = "py2app-0.10";
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/p/py2app/${name}.tar.gz";
> +      sha256 = "0pmaxrvx2vnlgsdlbzqr32v2j0n81n07x4xrc2nigfdnrxsxvcc2";
> +    };
> +
> +    doCheck = false;

here as well
