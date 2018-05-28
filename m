From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celf: init at 2013-07-25
Date: Mon, 28 May 2018 19:18:15 +0000
Message-ID: <41141.c392589765@nixpkgs.nixlore.dev>
In-Reply-To: <41141@nixpkgs.nixlore.dev>
References: <41141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41141#issuecomment-392589765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41141&attempt_id=7e30ca72-7ef3-458c-9d0c-c024a5fb72fa)

The following builds were skipped because they don't evaluate on aarch64-linux: celf

Partial log (click to expand)
```
Cannot nix-instantiate `celf' because:
[31;1merror:[0m while evaluating the attribute 'buildInputs' of the derivation 'celf-2013-07-25' at [1m/var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/pkgs/stdenv/generic/make-derivation.nix[0m:170:11:
while evaluating 'getOutput' at [1m/var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/lib/attrsets.nix[0m:450:23, called from undefined position:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/pkgs/stdenv/generic/make-derivation.nix[0m:108:17, called from undefined position:
callPackage_i686 not supported on system 'aarch64-linux'

```
