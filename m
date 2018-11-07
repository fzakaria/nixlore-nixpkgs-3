From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura-pdf-mupdf: 0.3.3 -> 0.3.4
Date: Wed, 07 Nov 2018 08:35:15 +0000
Message-ID: <49823.c436545546@nixpkgs.nixlore.dev>
In-Reply-To: <49823@nixpkgs.nixlore.dev>
References: <49823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49823#issuecomment-436545546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49823&attempt_id=9a7322a6-4a65-4cf7-aeb7-f5fb24129096)

The following builds were skipped because they don't evaluate on x86_64-darwin: zathura

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
