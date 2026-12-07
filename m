From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Mon, 07 Dec 2026 10:11:17 +0000
Message-ID: <564975.rc4823730032@nixpkgs.nixlore.dev>
In-Reply-To: <564975.patch.890985ea103d@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev> <564975.patch.890985ea103d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#discussion_r4823730032
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207101117.2JKMDTfBvQGdy8U66u3Dl8lqIsBiAdBe0nJR2yzupmQ@z>

> diff --git a/pkgs/by-name/th/theme-forge-solar-sail/package.nix b/pkgs/by-name/th/theme-forge-solar-sail/package.nix
> @@ -0,0 +1,60 @@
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
