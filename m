From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.6 -> 5.2.8
Date: Wed, 28 Feb 2018 18:35:37 +0000
Message-ID: <36127.c369337752@nixpkgs.nixlore.dev>
In-Reply-To: <36127@nixpkgs.nixlore.dev>
References: <36127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36127#issuecomment-369337752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36127&attempt_id=b0ff06a3-34fc-429b-96c7-e72b12beaf59)

Partial log (click to expand)
```
Package ‘virtualbox-modules-5.2.8-4.15.7’ in /var/lib/gc-of-borg/nix-test-rs-10/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-10/pkgs/os-specific/linux/virtualbox/default.nix:31 is not supported on ‘aarch64-linux’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
