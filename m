From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compcert: 3.1 -> 3.2
Date: Tue, 13 Feb 2018 23:04:25 +0000
Message-ID: <34946.c365435838@nixpkgs.nixlore.dev>
In-Reply-To: <34946@nixpkgs.nixlore.dev>
References: <34946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34946#issuecomment-365435838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34946&attempt_id=ab9b56d2-6bfe-4760-927d-e2d3c4099f24)

Partial log (click to expand)
```
Package ‘compcert-3.2’ in /home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/development/compilers/compcert/default.nix:40 has an unfree license (‘inria-compcert’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

```
