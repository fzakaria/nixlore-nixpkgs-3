From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Mon, 07 Dec 2026 10:15:21 +0000
Message-ID: <564975.rc4823777174@nixpkgs.nixlore.dev>
In-Reply-To: <564975.patch.d0b40ec8e300@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev> <564975.patch.d0b40ec8e300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#discussion_r4823777174
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207101521.dEBTN_hMNjRRx07oF8XaP5JqpiI4ZUZGbdqGVe4CCKQ@z>

> diff --git a/pkgs/by-name/th/theme-forge-stellar-loom/package.nix b/pkgs/by-name/th/theme-forge-stellar-loom/package.nix
> @@ -0,0 +1,61 @@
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
