From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theia-ide: init at 1.78.100
Date: Thu, 10 Sep 2026 21:07:51 +0000
Message-ID: <561191.rc3983506197@nixpkgs.nixlore.dev>
In-Reply-To: <561191.patch.ecce1d4ff009@nixpkgs.nixlore.dev>
References: <561191@nixpkgs.nixlore.dev> <561191.patch.ecce1d4ff009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561191#discussion_r3983506197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260910210751.yYdsi-T_jBluVW_UlBejMcDSpSHwhm4P1Zg11_GKqEg@z>

> diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
> @@ -0,0 +1,236 @@
> [...]
> +    outputHash =
> +      if stdenv.hostPlatform.isDarwin then
> +        "sha256-y9J1iR2lVXU7b0K6N7lAOyfme9CyT/kMrKJETVsKCY4="
> +      else if stdenv.hostPlatform.isAarch64 then
> +        "sha256-OWxtTgPkItbH+EC02GsZlZU3ifOulxiN+LtePdpCEyc="
> +      else
> +        "sha256-hpicgA5QtL+gAK7jXIgDMNvzMSqmjqlRdm+r2aYoqT4=";
> +    outputHashAlgo = "sha256";

```suggestion
```
