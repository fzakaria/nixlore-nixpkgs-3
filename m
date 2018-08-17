From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.07.09.00 -> 2018.08.13.00
Date: Fri, 17 Aug 2018 10:09:55 +0000
Message-ID: <45230.c413820814@nixpkgs.nixlore.dev>
In-Reply-To: <45230@nixpkgs.nixlore.dev>
References: <45230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45230#issuecomment-413820814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45230&attempt_id=e3e2a10d-a3ec-4db8-a982-53beb50ac2ff)

The following builds were skipped because they don't evaluate on aarch64-linux: folly

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
