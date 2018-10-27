From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.litecoin: 0.16.2 -> 0.16.3
Date: Sat, 27 Oct 2018 12:31:37 +0000
Message-ID: <49247.c433616399@nixpkgs.nixlore.dev>
In-Reply-To: <49247@nixpkgs.nixlore.dev>
References: <49247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49247#issuecomment-433616399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49247&attempt_id=ab784f6b-fcd1-4b60-bbc9-d17920dea2e7)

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
