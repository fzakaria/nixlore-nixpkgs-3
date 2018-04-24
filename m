From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] kerberos_server: allow choosing MIT or Heimdal
Date: Tue, 24 Apr 2018 15:07:19 +0000
Message-ID: <31832.c383967772@nixpkgs.nixlore.dev>
In-Reply-To: <31832@nixpkgs.nixlore.dev>
References: <31832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31832#issuecomment-383967772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31832&attempt_id=bc98894f-fe41-4e6b-87fe-280e62c84640)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.kerberos

Partial log (click to expand)
```
Cannot nix-instantiate `tests.kerberos' because:
[31;1merror:[0m while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/nixos/release.nix[0m:23:8, called from [1m/var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/lib/attrsets.nix[0m:282:43:
while evaluating 'hydraJob' at [1m/var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/lib/customisation.nix[0m:162:14, called from [1m/var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/nixos/release.nix[0m:23:16:
while evaluating the attribute 'system' at [1m/var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/lib/customisation.nix[0m:167:24:
attribute 'system' missing, at [1m/var/lib/gc-of-borg/nix-test-rs-23/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-23/lib/customisation.nix[0m:167:10

```
