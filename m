From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Wed, 04 Nov 2026 14:48:16 +0000
Message-ID: <582923.rc4469021503@nixpkgs.nixlore.dev>
In-Reply-To: <582923.patch.e55d9dde3c1f@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.patch.e55d9dde3c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4469021503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104144816.BffJJpGbhhU9AncdCMAH1rlu5BTxW4gx2cOMjrKnJVg@z>

> diff --git a/pkgs/development/python-modules/hassette-wire/default.nix b/pkgs/development/python-modules/hassette-wire/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "hassette_wire";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-oELp5nh07om/OItqhV70+gw+l6kpbDlpF4ykhVD+r8c=";
> +  };
> +
> +  build-system = [ uv-build ];

do they do pinning?
