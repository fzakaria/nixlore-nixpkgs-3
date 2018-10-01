From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala: 2.12.6 -> 2.12.7
Date: Mon, 01 Oct 2018 00:26:02 +0000
Message-ID: <47571.c425763653@nixpkgs.nixlore.dev>
In-Reply-To: <47571@nixpkgs.nixlore.dev>
References: <47571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47571#issuecomment-425763653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47571&attempt_id=6c6d32a3-e2cd-4a47-a783-d2b41f979104)

The following builds were skipped because they don't evaluate on aarch64-linux: scala

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
