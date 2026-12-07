From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Mon, 07 Dec 2026 10:01:21 +0000
Message-ID: <564975.rc4823618043@nixpkgs.nixlore.dev>
In-Reply-To: <564975.patch.3471614e8b9e@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev> <564975.patch.3471614e8b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#discussion_r4823618043
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207100121.w6B71NdpThfRB63Mfj9RnatinanBNvjbdPg5dBFLbDY@z>

> diff --git a/pkgs/by-name/th/theme-forge-nebular-fusion/package.nix b/pkgs/by-name/th/theme-forge-nebular-fusion/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  strictDeps = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/Knowledge-Forge-AI/theme-forge-nebular-fusion/releases/download/v0.4.0/theme-forge-nebular-fusion-v0.4.0-aarch64-apple-darwin.tar.gz";
> +    hash = "sha256-z0JZjav6G3icOJwMZ/sEIPvz6cOUfdk/hHi2DsJlKJE=";
> +  };
> +
> +  sourceRoot = ".";

`"."` relates to the folder, you're currently inside. Why do you even need to specify this?
