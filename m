From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-vpnc: 1.2.4 -> 1.2.6
Date: Mon, 23 Jul 2018 21:37:15 +0000
Message-ID: <44031.c407209347@nixpkgs.nixlore.dev>
In-Reply-To: <44031@nixpkgs.nixlore.dev>
References: <44031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44031#issuecomment-407209347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44031&attempt_id=56e8c1ce-1850-4345-ba1a-10331d10406e)

The following builds were skipped because they don't evaluate on x86_64-darwin: networkmanager-vpnc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
