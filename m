From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnftnl: 1.0.9 -> 1.1.0
Date: Wed, 02 May 2018 20:48:03 +0000
Message-ID: <39880.c386115921@nixpkgs.nixlore.dev>
In-Reply-To: <39880@nixpkgs.nixlore.dev>
References: <39880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39880#issuecomment-386115921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39880&attempt_id=bb92833e-3b59-41eb-a8f0-7eb85ba92ab7)

The following builds were skipped because they don't evaluate on x86_64-darwin: libnftnl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
