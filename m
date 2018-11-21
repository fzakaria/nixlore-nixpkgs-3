From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxipng: 2.1.0 -> 2.1.6
Date: Wed, 21 Nov 2018 22:39:29 +0000
Message-ID: <50895.c440833808@nixpkgs.nixlore.dev>
In-Reply-To: <50895@nixpkgs.nixlore.dev>
References: <50895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50895#issuecomment-440833808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50895&attempt_id=a99df434-59cb-4f39-89c2-6975add0e92e)

The following builds were skipped because they don't evaluate on aarch64-linux: oxipng

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
