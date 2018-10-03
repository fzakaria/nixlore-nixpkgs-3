From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disorderfs: 0.5.3 -> 0.5.4
Date: Wed, 03 Oct 2018 21:22:09 +0000
Message-ID: <47815.c426808260@nixpkgs.nixlore.dev>
In-Reply-To: <47815@nixpkgs.nixlore.dev>
References: <47815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47815#issuecomment-426808260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47815&attempt_id=c6e757de-18a4-4dc1-b45a-1e3fee32f716)

The following builds were skipped because they don't evaluate on aarch64-linux: disorderfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
