From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Mon, 07 Dec 2026 10:13:30 +0000
Message-ID: <564975.rc4823755691@nixpkgs.nixlore.dev>
In-Reply-To: <564975.patch.a47aca0f863b@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev> <564975.patch.a47aca0f863b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#discussion_r4823755691
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207101330.ZOFBhWhb9ebk6cjZqLFojkmhmVIBEf32_Jsp3iMehsM@z>

> diff --git a/pkgs/by-name/th/theme-forge-stellar-burst/package.nix b/pkgs/by-name/th/theme-forge-stellar-burst/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/Knowledge-Forge-AI/theme-forge-stellar-burst/releases/download/v0.5.0/theme-forge-stellar-burst-staging.tar.gz";
> +    hash = "sha256-ovSqJmxoFqdKuUgYizxOl7k9H6WJiZTdJh/mm1a+4AY=";
> +  };
> +
> +  sourceRoot = ".";

Same as before
