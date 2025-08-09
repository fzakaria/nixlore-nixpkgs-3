From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-grotesk: init at 2.0.0
Date: Sat, 09 Aug 2025 21:34:40 +0000
Message-ID: <382019.rc2264985705@nixpkgs.nixlore.dev>
In-Reply-To: <382019.patch.c39c8b8445be@nixpkgs.nixlore.dev>
References: <382019@nixpkgs.nixlore.dev> <382019.patch.c39c8b8445be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382019#discussion_r2264985705
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250809213440.apPMaJ0JcCyEqzXLmZO-59B-SSfbpV07SyxSPLX7g3k@z>

> diff --git a/pkgs/by-name/sp/space-grotesk/package.nix b/pkgs/by-name/sp/space-grotesk/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    install -Dm644 SpaceGrotesk-${version}/ttf/static/*.ttf $out/share/fonts/truetype/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://floriankarsten.github.io/space-grotesk";
> +    description = "A proportional sans-serif typeface retaining monospace's idiosyncratic details while optimizing for improved readability";

```suggestion
    description = "Proportional sans-serif typeface retaining monospace's idiosyncratic details while optimizing for improved readability";
```
Not start with the definite or an indefinite article.
