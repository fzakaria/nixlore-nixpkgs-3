From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 15:35:21 +0000
Message-ID: <600199.rc4874878268@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4874878268
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153521.c2af0XGf3iMmAr-lSk1RDyd1YItZ3aJ7DUAHm94ruM4@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  pytest-xdist,
> +}:
> +
> +let
> +  version = "3.0.5";
> +  fftw' = fftw.override { enableMpi = true; };
> +in
> +buildPythonPackage {

adapt `finalAttrs`
