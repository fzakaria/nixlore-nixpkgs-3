From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 2.2.128100.0627 -> 2.2.128200.0702
Date: Tue, 03 Jul 2018 16:54:25 +0000
Message-ID: <42922.c402224006@nixpkgs.nixlore.dev>
In-Reply-To: <42922@nixpkgs.nixlore.dev>
References: <42922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42922#issuecomment-402224006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42922&attempt_id=f9c1d515-ceb6-4001-a7ea-cfd1e0f0ae04)

The following builds were skipped because they don't evaluate on aarch64-linux: zoom-us

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
