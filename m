From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webmetro: init => unstable-20180426
Date: Sat, 05 May 2018 05:33:19 +0000
Message-ID: <39673.c386781053@nixpkgs.nixlore.dev>
In-Reply-To: <39673@nixpkgs.nixlore.dev>
References: <39673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39673#issuecomment-386781053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39673&attempt_id=273ef56f-6e3a-4895-b20b-4ec25006bda7)

The following builds were skipped because they don't evaluate on aarch64-linux: webmetro

Partial log (click to expand)
```
Cannot nix-instantiate `webmetro' because:
[31;1merror:[0m while evaluating 'callPackageWith' at [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/lib/customisation.nix[0m:113:35, called from [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/pkgs/top-level/all-packages.nix[0m:12984:14:
while evaluating 'makeOverridable' at [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/lib/customisation.nix[0m:72:24, called from [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/lib/customisation.nix[0m:117:8:
syntax error, unexpected ID, expecting '.' or '=', at [1m/var/lib/gc-of-borg/nix-test-rs-27/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-27/pkgs/servers/webmetro/default.nix[0m:31:12

```
