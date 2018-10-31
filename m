From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avldrums-lv2: init at 0.3.0
Date: Wed, 31 Oct 2018 17:35:20 +0000
Message-ID: <48896.c434779661@nixpkgs.nixlore.dev>
In-Reply-To: <48896@nixpkgs.nixlore.dev>
References: <48896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48896#issuecomment-434779661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48896&attempt_id=28e1f136-8bda-4190-9449-26500f20d3ad)

The following builds were skipped because they don't evaluate on x86_64-darwin: avldrums-lv2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
