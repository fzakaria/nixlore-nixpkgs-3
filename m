From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r-prusa3d: 1.41.1 -> 1.41.2
Date: Thu, 29 Nov 2018 04:28:27 +0000
Message-ID: <51209.c442702438@nixpkgs.nixlore.dev>
In-Reply-To: <51209@nixpkgs.nixlore.dev>
References: <51209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51209#issuecomment-442702438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51209&attempt_id=002be459-e455-4dea-aec9-0840385c622e)

The following builds were skipped because they don't evaluate on aarch64-linux: slic3r-prusa3d

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
