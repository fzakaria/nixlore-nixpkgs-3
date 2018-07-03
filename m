From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: 3.0.2816 -> 3.2.2840
Date: Tue, 03 Jul 2018 20:20:12 +0000
Message-ID: <42936.c402280676@nixpkgs.nixlore.dev>
In-Reply-To: <42936@nixpkgs.nixlore.dev>
References: <42936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42936#issuecomment-402280676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42936&attempt_id=301784ba-08f0-4a4e-80e7-20818b2a5f16)

The following builds were skipped because they don't evaluate on aarch64-linux: wire-desktop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
