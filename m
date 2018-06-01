From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify: 1.0.79.223.g92622cc2-21 -> 1.0.80.480.g51b03ac3-13
Date: Fri, 01 Jun 2018 15:50:16 +0000
Message-ID: <41356.c393922895@nixpkgs.nixlore.dev>
In-Reply-To: <41356@nixpkgs.nixlore.dev>
References: <41356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41356#issuecomment-393922895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41356&attempt_id=ab572b56-1025-46aa-a206-792066784744)

The following builds were skipped because they don't evaluate on x86_64-linux: spotify

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
