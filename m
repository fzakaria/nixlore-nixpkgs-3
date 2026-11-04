From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Wed, 04 Nov 2026 14:48:41 +0000
Message-ID: <582923.rc4469026389@nixpkgs.nixlore.dev>
In-Reply-To: <582923.patch.b51f20052650@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.patch.b51f20052650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4469026389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104144841.vCpd_Ad8n6MU2JcOoP-qlz-LUoCZ0_4lG8ln_rv-4C0@z>

> diff --git a/pkgs/development/python-modules/hassette/default.nix b/pkgs/development/python-modules/hassette/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-6gT4SR6qYS2S8Os8AfvHxppTXrz2RRD6UcpOeZus1og=";
> +  };
> +
> +  build-system = [ uv-build ];

same as above
