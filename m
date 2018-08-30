From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libivykis: 0.42.2 -> 0.42.3
Date: Thu, 30 Aug 2018 22:40:54 +0000
Message-ID: <45824.c417490541@nixpkgs.nixlore.dev>
In-Reply-To: <45824@nixpkgs.nixlore.dev>
References: <45824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45824#issuecomment-417490541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45824&attempt_id=7d9e27f1-00c1-4d65-8d4e-86506d1ca334)

The following builds were skipped because they don't evaluate on x86_64-darwin: libivykis

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
