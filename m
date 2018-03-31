From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-ltc: 3.0.6.2 -> 3.1.2.1
Date: Sat, 31 Mar 2018 20:00:19 +0000
Message-ID: <38250.c377719279@nixpkgs.nixlore.dev>
In-Reply-To: <38250@nixpkgs.nixlore.dev>
References: <38250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38250#issuecomment-377719279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38250&attempt_id=c0066ce1-0e74-408e-b2df-64b6314754ed)

The following builds were skipped because they don't evaluate on x86_64-darwin: electrum-ltc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
