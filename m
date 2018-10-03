From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disorderfs: 0.5.3 -> 0.5.4
Date: Wed, 03 Oct 2018 21:22:06 +0000
Message-ID: <47815.c426808245@nixpkgs.nixlore.dev>
In-Reply-To: <47815@nixpkgs.nixlore.dev>
References: <47815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47815#issuecomment-426808245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47815&attempt_id=c70fb044-1cfe-4238-93e7-e1c3c4afd339)

The following builds were skipped because they don't evaluate on x86_64-darwin: disorderfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
