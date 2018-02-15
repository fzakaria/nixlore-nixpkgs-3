From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8812au: 4.3.20 -> 5.2.20_25672.20171213
Date: Thu, 15 Feb 2018 08:17:14 +0000
Message-ID: <34995.c365854351@nixpkgs.nixlore.dev>
In-Reply-To: <34995@nixpkgs.nixlore.dev>
References: <34995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34995#issuecomment-365854351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34995&attempt_id=aee43b81-4844-4224-87c6-6d2f0f70614b)

Partial log (click to expand)
```
Package ‘rtl8812au-4.9.81-5.2.20_25672.20171213’ in /var/lib/gc-of-borg/nix-test-rs-3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-3/pkgs/os-specific/linux/rtl8812au/default.nix:31 is not supported on ‘aarch64-linux’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
