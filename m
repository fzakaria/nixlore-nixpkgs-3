From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twemoji-color-font: 1.3 -> 1.4
Date: Wed, 15 Aug 2018 17:24:54 +0000
Message-ID: <45065.c413271204@nixpkgs.nixlore.dev>
In-Reply-To: <45065@nixpkgs.nixlore.dev>
References: <45065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45065#issuecomment-413271204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45065&attempt_id=706498b7-2ab0-4d4f-8d01-1608e7b5d3b7)

The following builds were skipped because they don't evaluate on x86_64-darwin: twemoji-color-font

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
