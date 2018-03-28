From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-panel: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 10:12:18 +0000
Message-ID: <37982.c376834520@nixpkgs.nixlore.dev>
In-Reply-To: <37982@nixpkgs.nixlore.dev>
References: <37982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37982#issuecomment-376834520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37982&attempt_id=9ffbe658-840e-4a27-91c6-e18e3be2b589)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-panel

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
