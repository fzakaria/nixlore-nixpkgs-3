From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixdoc: init at 1.0.1
Date: Sun, 28 Oct 2018 22:16:31 +0000
Message-ID: <49358.c433746624@nixpkgs.nixlore.dev>
In-Reply-To: <49358@nixpkgs.nixlore.dev>
References: <49358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49358#issuecomment-433746624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49358&attempt_id=3a3c7ffb-8fe7-4715-95e0-6b8c429d2ebc)

The following builds were skipped because they don't evaluate on aarch64-linux: nixdoc

Partial log (click to expand)
```
Cannot nix-instantiate `nixdoc' because:
error: while evaluating 'callPackageWith' at /var/lib/gc-of-borg/nix-test-rs-6/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-6/lib/customisation.nix:108:35, called from /var/lib/gc-of-borg/nix-test-rs-6/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-6/pkgs/top-level/all-packages.nix:22161:12:
while evaluating 'makeOverridable' at /var/lib/gc-of-borg/nix-test-rs-6/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-6/lib/customisation.nix:67:24, called from /var/lib/gc-of-borg/nix-test-rs-6/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-6/lib/customisation.nix:112:8:
undefined variable 'stdenv' at /var/lib/gc-of-borg/nix-test-rs-6/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-6/pkgs/tools/nix/nixdoc/default.nix:14:18

```
