From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatekbd: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 12:36:36 +0000
Message-ID: <37995.c376870912@nixpkgs.nixlore.dev>
In-Reply-To: <37995@nixpkgs.nixlore.dev>
References: <37995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37995#issuecomment-376870912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37995&attempt_id=48f5ba42-78b2-4482-8003-35771bed2e27)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.libmatekbd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
