From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Mon, 07 Dec 2026 10:14:44 +0000
Message-ID: <564975.rc4823769199@nixpkgs.nixlore.dev>
In-Reply-To: <564975.patch.d0b40ec8e300@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev> <564975.patch.d0b40ec8e300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#discussion_r4823769199
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207101444.nr7guWpTfIyt0NntijjQF-vMmS7sHVFK8Asytgi8Y_o@z>

> diff --git a/pkgs/by-name/th/theme-forge-stellar-loom/package.nix b/pkgs/by-name/th/theme-forge-stellar-loom/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  fetchurl,
> +  makeWrapper,
> +  nodejs_22,
> +  python3,
> +  runCommand,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {

I think, this is a [nodejs package](https://nixos.wiki/wiki/Node.js)
