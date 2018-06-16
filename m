From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opera: 50.0.2762.45 -> 53.0.2907.99
Date: Sat, 16 Jun 2018 11:33:39 +0000
Message-ID: <42097.c397806448@nixpkgs.nixlore.dev>
In-Reply-To: <42097@nixpkgs.nixlore.dev>
References: <42097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42097#issuecomment-397806448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42097&attempt_id=8fb84b87-1c8f-4cac-ba53-c4a6c34a2ee0)

The following builds were skipped because they don't evaluate on aarch64-linux: opera

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
