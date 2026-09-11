From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theia-ide: init at 1.78.100
Date: Fri, 11 Sep 2026 07:17:25 +0000
Message-ID: <561191.rc3986784927@nixpkgs.nixlore.dev>
In-Reply-To: <561191.rc3983506197@nixpkgs.nixlore.dev>
References: <561191@nixpkgs.nixlore.dev> <561191.rc3983506197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561191#discussion_r3986784927
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260911071725.S6HzDstqTrFZ9hKQwjT6AaM-OkMqQ--zJP36yAD8D8g@z>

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

Applied
