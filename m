From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Mon, 07 Dec 2026 10:06:27 +0000
Message-ID: <564975.rc4823676318@nixpkgs.nixlore.dev>
In-Reply-To: <564975.patch.890985ea103d@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev> <564975.patch.890985ea103d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#discussion_r4823676318
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207100627.1jQm-HrRaMKGqNPN07IzOo9Ki-sIgnah1rV6-kkgzMA@z>

> diff --git a/pkgs/by-name/th/theme-forge-solar-sail/package.nix b/pkgs/by-name/th/theme-forge-solar-sail/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/Knowledge-Forge-AI/theme-forge-solar-sail/releases/download/v0.1.0/knowledge-forge-ai-theme-forge-solar-sail-0.1.0.tgz";
> +    hash = "sha256-E70mcQ877ZVVXgQKatLhPv2RQkQC7Ya+KTTIru0Y5oQ=";
> +  };
> +
> +  # Upstream's release contains readable, transpiled JavaScript and no runtime
> +  # npm dependencies. This installs those published files, not a TypeScript build.
> +  sourceRoot = "package";

???
