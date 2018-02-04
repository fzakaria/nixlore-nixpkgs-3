From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu-pro: 17.10 -> 17.50
Date: Sun, 04 Feb 2018 19:55:41 +0000
Message-ID: <34594.c362934442@nixpkgs.nixlore.dev>
In-Reply-To: <34594@nixpkgs.nixlore.dev>
References: <34594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34594#issuecomment-362934442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34594&attempt_id=2ac6e67e-1eb7-4c2f-b9d0-215d8fe37bc8)

Partial log (click to expand)
```
Package ‘amdgpu-pro-17.50-4.14.17’ in /home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/os-specific/linux/amdgpu-pro/default.nix:162 has an unfree license (‘unfree’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

```
