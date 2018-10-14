From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.30.3 -> 0.30.4
Date: Sun, 14 Oct 2018 11:44:36 +0000
Message-ID: <48392.c429619643@nixpkgs.nixlore.dev>
In-Reply-To: <48392@nixpkgs.nixlore.dev>
References: <48392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48392#issuecomment-429619643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48392&attempt_id=8ebcaf83-12a0-4914-a7a7-7de18534a4e8)

The following builds were skipped because they don't evaluate on aarch64-linux: metabase

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
