From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collectd: kafka patch for 18.03
Date: Sat, 03 Mar 2018 17:00:35 +0000
Message-ID: <36257.c370162877@nixpkgs.nixlore.dev>
In-Reply-To: <36257@nixpkgs.nixlore.dev>
References: <36257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36257#issuecomment-370162877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36257&attempt_id=13cf1eb1-4549-47b4-85f0-22a2d8179a70)

Partial log (click to expand)
```
Package ‘oraclejdk-8u161’ in /var/lib/gc-of-borg/nix-test-rs-18/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-18/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix:71 has an unfree license (‘unfree’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

```
