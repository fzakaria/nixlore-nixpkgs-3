From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard-tools: 2.18.5 -> 2.18.7
Date: Thu, 14 Jun 2018 07:05:54 +0000
Message-ID: <41975.c397193725@nixpkgs.nixlore.dev>
In-Reply-To: <41975@nixpkgs.nixlore.dev>
References: <41975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41975#issuecomment-397193725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41975&attempt_id=6da94879-1631-4782-9f50-1e5f0d945598)

The following builds were skipped because they don't evaluate on aarch64-linux: picard-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
