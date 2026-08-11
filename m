From: "BrockoliniMorgan" <BrockoliniMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Tue, 11 Aug 2026 02:12:17 +0000
Message-ID: <421765.rc3754792836@nixpkgs.nixlore.dev>
In-Reply-To: <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev> <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#discussion_r3754792836
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260811021217.8IyoyYZB78DaCCAPUHnd6dH-s1HIaK4619yUC5X4dWc@z>

> diff --git a/pkgs/development/python-modules/slycot/default.nix b/pkgs/development/python-modules/slycot/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [
> +    blas
> +    lapack
> +    numpy
> +    scipy

Scipy is listed as a test input in pyproject.toml, so it should be under checkInputs
