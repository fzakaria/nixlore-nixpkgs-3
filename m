From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-grotesk: init at 2.0.0
Date: Fri, 14 Feb 2025 22:45:14 +0000
Message-ID: <382019.rc1956798218@nixpkgs.nixlore.dev>
In-Reply-To: <382019.patch.c39c8b8445be@nixpkgs.nixlore.dev>
References: <382019@nixpkgs.nixlore.dev> <382019.patch.c39c8b8445be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382019#discussion_r1956798218
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250214224514.v3s1TErUwP0NaS3XkTm6BrYt2A80V-sMTEzPvi-G1J4@z>

> diff --git a/pkgs/by-name/sp/space-grotesk/package.nix b/pkgs/by-name/sp/space-grotesk/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    homepage = "https://floriankarsten.github.io/space-grotesk";
> +    description = "A proportional sans-serif typeface retaining monospace's idiosyncratic details while optimizing for improved readability";
> +    longDescription = ''
> +      Space Grotesk is a proportional sans-serif typeface variant based on Colophon
> +      Foundry's fixed-width Space Mono family (2016). Originally designed by Florian
> +      Karsten in 2018, Space Grotesk retains the monospace's idiosyncratic details
> +      while optimizing for improved readability at non-display sizes.
> +    '';

```suggestion
    '';
    changelog = "https://github.com/floriankarsten/space-grotesk/releases/tag/${version}/CHANGELOG.md"
```
