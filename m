From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatsort: 1.3.365 -> 1.4.2.439
Date: Fri, 30 Mar 2018 03:09:46 +0000
Message-ID: <38098.c377433496@nixpkgs.nixlore.dev>
In-Reply-To: <38098@nixpkgs.nixlore.dev>
References: <38098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38098#issuecomment-377433496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38098&attempt_id=18721713-b7b1-4adc-a4e4-76c04aa0a83e)

The following builds were skipped because they don't evaluate on x86_64-darwin: fatsort

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
