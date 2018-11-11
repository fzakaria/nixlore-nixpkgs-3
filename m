From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: stable -> 415.13
Date: Sun, 11 Nov 2018 01:01:14 +0000
Message-ID: <49950.c437634591@nixpkgs.nixlore.dev>
In-Reply-To: <49950@nixpkgs.nixlore.dev>
References: <49950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49950#issuecomment-437634591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49950&attempt_id=e22ae802-4e2e-4eda-8670-20913c1533a7)

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages.nvidia_x11_beta

Partial log (click to expand)
```
Cannot nix-instantiate `linuxPackages.nvidia_x11_beta' because:
error: while evaluating the attribute 'beta' at /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/pkgs/os-specific/linux/nvidia-x11/default.nix:40:3:
while evaluating 'generic' at /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/pkgs/os-specific/linux/nvidia-x11/default.nix:4:13, called from /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/pkgs/os-specific/linux/nvidia-x11/default.nix:40:10:
while evaluating 'callPackageWith' at /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/lib/customisation.nix:108:35, called from /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/pkgs/os-specific/linux/nvidia-x11/default.nix:4:19:
while evaluating 'makeOverridable' at /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/lib/customisation.nix:67:24, called from /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/lib/customisation.nix:112:8:
while evaluating anonymous function at /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/pkgs/os-specific/linux/nvidia-x11/generic.nix:15:1, called from /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/lib/customisation.nix:69:12:
assertion failed at /var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/pkgs/os-specific/linux/nvidia-x11/generic.nix:27:1

```
