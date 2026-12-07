From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Mon, 07 Dec 2026 10:02:32 +0000
Message-ID: <564975.rc4823631143@nixpkgs.nixlore.dev>
In-Reply-To: <564975.patch.3471614e8b9e@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev> <564975.patch.3471614e8b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#discussion_r4823631143
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207100232.E36KN_Zpgau3WnQrF06L-10_ugyC5Zb06djjSOsMXmk@z>

> diff --git a/pkgs/by-name/th/theme-forge-nebular-fusion/package.nix b/pkgs/by-name/th/theme-forge-nebular-fusion/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.smoke =
> +    runCommand "${finalAttrs.pname}-smoke"
> +      {
> +        __structuredAttrs = true;
> +        strictDeps = true;

not needed
