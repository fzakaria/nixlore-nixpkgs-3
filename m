From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gtk: 0.11 -> 0.99
Date: Wed, 08 Aug 2018 03:57:05 +0000
Message-ID: <44661.c411276687@nixpkgs.nixlore.dev>
In-Reply-To: <44661@nixpkgs.nixlore.dev>
References: <44661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44661#issuecomment-411276687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44661&attempt_id=b2c86684-8d60-40fd-86ae-3b41b1a403b7)

The following builds were skipped because they don't evaluate on x86_64-darwin: xdg-desktop-portal-gtk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
