From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.aeon: 0.9.14.0 -> 0.12.0.0
Date: Sat, 02 Jun 2018 04:36:11 +0000
Message-ID: <41384.c394057670@nixpkgs.nixlore.dev>
In-Reply-To: <41384@nixpkgs.nixlore.dev>
References: <41384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41384#issuecomment-394057670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41384&attempt_id=dccee8eb-fd44-44d3-93e9-108ba72a47eb)

The following builds were skipped because they don't evaluate on aarch64-linux: altcoins.aeon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
