From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disorderfs: 0.5.4 -> 0.5.5
Date: Sat, 10 Nov 2018 08:07:28 +0000
Message-ID: <50144.c437566766@nixpkgs.nixlore.dev>
In-Reply-To: <50144@nixpkgs.nixlore.dev>
References: <50144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50144#issuecomment-437566766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50144&attempt_id=e48de6c6-699b-451f-bacf-9ca2cce944b5)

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
