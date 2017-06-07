From: "KentJames" <KentJames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add astropy to nixpkgs.
Date: Wed, 07 Jun 2017 13:48:26 +0000
Message-ID: <26444.rc120629614@nixpkgs.nixlore.dev>
In-Reply-To: <26444.rc120591272@nixpkgs.nixlore.dev>
References: <26444@nixpkgs.nixlore.dev> <26444.rc120591272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26444#discussion_r120629614
X-GitHub-Login: KentJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = false;
> +  buildInputs = [ numpy ];
> +
> +
> +  meta = {
> +    description = "Astronomy/Astrophysics library for Python";
> +    homepage = "http://www.astropy.org";
> +    license = stdenv.lib.licenses.bsd3;

Yes. I've added myself to maintainers.nix.
