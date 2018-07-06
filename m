From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r-prusa3d: 1.40.0 -> 1.40.1
Date: Fri, 06 Jul 2018 09:21:43 +0000
Message-ID: <43102.c402979459@nixpkgs.nixlore.dev>
In-Reply-To: <43102@nixpkgs.nixlore.dev>
References: <43102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43102#issuecomment-402979459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43102&attempt_id=32b65ecc-488b-472d-bdbe-067f453bc37b)

The following builds were skipped because they don't evaluate on x86_64-darwin: slic3r-prusa3d

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
