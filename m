From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Mon, 07 Dec 2026 10:13:13 +0000
Message-ID: <564975.rc4823752491@nixpkgs.nixlore.dev>
In-Reply-To: <564975.patch.a47aca0f863b@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev> <564975.patch.a47aca0f863b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#discussion_r4823752491
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207101313.1NRJOkqNXxcVqSP6THJD09D_kmb19mgZKM0edJ3B57k@z>

> diff --git a/pkgs/by-name/th/theme-forge-stellar-burst/package.nix b/pkgs/by-name/th/theme-forge-stellar-burst/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  version = "0.5.0";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/Knowledge-Forge-AI/theme-forge-stellar-burst/releases/download/v0.5.0/theme-forge-stellar-burst-staging.tar.gz";
> +    hash = "sha256-ovSqJmxoFqdKuUgYizxOl7k9H6WJiZTdJh/mm1a+4AY=";
> +  };

Use `fetchFromGithub`
