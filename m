From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] epson-workforce-635-nx625-series: init at 1.0.1
Date: Sun, 21 Oct 2018 22:07:52 +0000
Message-ID: <48752.c431708517@nixpkgs.nixlore.dev>
In-Reply-To: <48752@nixpkgs.nixlore.dev>
References: <48752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48752#issuecomment-431708517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48752&attempt_id=2d84b2c1-b887-4174-815d-8bb202207356)

The following builds were skipped because they don't evaluate on aarch64-linux: epson-workforce-635-nx625-series

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
