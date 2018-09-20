From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.litecoin: 0.16.0 -> 0.16.2
Date: Thu, 20 Sep 2018 16:34:56 +0000
Message-ID: <47007.c423249881@nixpkgs.nixlore.dev>
In-Reply-To: <47007@nixpkgs.nixlore.dev>
References: <47007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47007#issuecomment-423249881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47007&attempt_id=1776fda9-9c4e-476f-a59e-2af8535caa73)

The following builds were skipped because they don't evaluate on x86_64-darwin: altcoins.litecoin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
