From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp_ethereum: mark as broken
Date: Thu, 01 Mar 2018 09:15:33 +0000
Message-ID: <36156.c369527590@nixpkgs.nixlore.dev>
In-Reply-To: <36156@nixpkgs.nixlore.dev>
References: <36156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36156#issuecomment-369527590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36156&attempt_id=3db3cbb7-6fa6-4dbf-9836-a7d00a7fd199)

Partial log (click to expand)
```
Package ‘cpp-ethereum-1.3.0’ in /var/lib/gc-of-borg/nix-test-rs-24/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-24/pkgs/applications/misc/cpp-ethereum/default.nix:78 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
