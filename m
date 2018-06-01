From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify: 1.0.79.223.g92622cc2-21 -> 1.0.80.480.g51b03ac3-13
Date: Fri, 01 Jun 2018 15:50:15 +0000
Message-ID: <41356.c393922888@nixpkgs.nixlore.dev>
In-Reply-To: <41356@nixpkgs.nixlore.dev>
References: <41356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41356#issuecomment-393922888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41356&attempt_id=c3d0579c-2714-4764-8230-ee73a8af5ca0)

The following builds were skipped because they don't evaluate on aarch64-linux: spotify

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
