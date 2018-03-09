From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pig: 0.14.0 -> 0.16.0
Date: Fri, 09 Mar 2018 16:40:26 +0000
Message-ID: <36664.c371866902@nixpkgs.nixlore.dev>
In-Reply-To: <36664@nixpkgs.nixlore.dev>
References: <36664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36664#issuecomment-371866902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36664&attempt_id=e61a2083-8b57-46e9-a927-51b6370d7b7c)

Partial log (click to expand)
```
Package ‘oraclejre-8u161’ in /var/lib/gc-of-borg/nix-test-rs-7/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-7/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix:71 has an unfree license (‘unfree’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

```
