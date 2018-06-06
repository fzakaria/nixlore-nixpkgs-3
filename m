From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.parity-ui: 0.2.1 -> 0.2.5
Date: Wed, 06 Jun 2018 05:52:52 +0000
Message-ID: <41533.c394948496@nixpkgs.nixlore.dev>
In-Reply-To: <41533@nixpkgs.nixlore.dev>
References: <41533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41533#issuecomment-394948496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41533&attempt_id=4d94187d-5d84-43fb-8590-00bfa24d7b59)

The following builds were skipped because they don't evaluate on x86_64-darwin: altcoins.parity-ui

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
