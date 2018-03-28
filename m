From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.phc-intel: 0.4.0-rev24 -> 0.4.0-rev25
Date: Wed, 28 Mar 2018 20:35:41 +0000
Message-ID: <38016.c377027220@nixpkgs.nixlore.dev>
In-Reply-To: <38016@nixpkgs.nixlore.dev>
References: <38016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38016#issuecomment-377027220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38016&attempt_id=f133fb99-2cd4-45fe-a905-d7ff49f896ae)

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages_latest.phc-intel

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
