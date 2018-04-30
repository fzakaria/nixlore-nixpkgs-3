From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/osquery: add test
Date: Mon, 30 Apr 2018 13:41:47 +0000
Message-ID: <39709.c385401321@nixpkgs.nixlore.dev>
In-Reply-To: <39709@nixpkgs.nixlore.dev>
References: <39709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39709#issuecomment-385401321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39709&attempt_id=da47f8ec-70e8-4b7c-9d91-7048d35690bb)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.osquery

Partial log (click to expand)
```
Cannot nix-instantiate `tests.osquery' because:
[31;1merror:[0m while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/nixos/release.nix[0m:23:8, called from [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/lib/attrsets.nix[0m:282:43:
while evaluating 'hydraJob' at [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/lib/customisation.nix[0m:162:14, called from [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/nixos/release.nix[0m:23:16:
while evaluating 'importTest' at [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/nixos/release.nix[0m:15:26, called from [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/nixos/release.nix[0m:23:26:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/nixos/tests/make-test.nix[0m:1:4, called from [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/nixos/release.nix[0m:15:34:
anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/nixos/tests/osquery.nix[0m:1:25 called with unexpected argument 'system', at [1m/var/lib/gc-of-borg/nix-test-rs-21/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-21/nixos/tests/make-test.nix[0m:5:41

```
