From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.61 -> 1.2.70
Date: Thu, 20 Sep 2018 19:20:50 +0000
Message-ID: <47038.c423301898@nixpkgs.nixlore.dev>
In-Reply-To: <47038@nixpkgs.nixlore.dev>
References: <47038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47038#issuecomment-423301898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47038&attempt_id=d0a3ddf0-3426-44b1-8209-79a141c3ded2)

The following builds were skipped because they don't evaluate on aarch64-linux: kotlin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
