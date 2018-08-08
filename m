From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcftools: 0.1.15 -> 0.1.16
Date: Wed, 08 Aug 2018 07:59:50 +0000
Message-ID: <44681.c411321450@nixpkgs.nixlore.dev>
In-Reply-To: <44681@nixpkgs.nixlore.dev>
References: <44681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44681#issuecomment-411321450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44681&attempt_id=6e0f0ad6-69ac-4b3c-b21c-ea12d7143e45)

The following builds were skipped because they don't evaluate on x86_64-darwin: vcftools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
