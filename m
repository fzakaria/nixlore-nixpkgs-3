From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.rpy2: 2.9.3 -> 2.9.4
Date: Wed, 24 Oct 2018 07:13:45 +0000
Message-ID: <48963.c432540227@nixpkgs.nixlore.dev>
In-Reply-To: <48963@nixpkgs.nixlore.dev>
References: <48963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48963#issuecomment-432540227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48963&attempt_id=63a35fa9-295e-4214-afa6-b58aef1a858e)

The following builds were skipped because they don't evaluate on aarch64-linux: python36Packages.rpy2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
