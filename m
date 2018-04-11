From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.bitcoin-abc: 0.16.2 -> 0.17.0
Date: Wed, 11 Apr 2018 09:18:39 +0000
Message-ID: <38743.c380385572@nixpkgs.nixlore.dev>
In-Reply-To: <38743@nixpkgs.nixlore.dev>
References: <38743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38743#issuecomment-380385572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38743&attempt_id=70aa6d99-06b9-446c-ba93-bb7202947193)

The following builds were skipped because they don't evaluate on x86_64-darwin: altcoins.bitcoin-abc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
