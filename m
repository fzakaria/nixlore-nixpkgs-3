From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adb-sync: use python3
Date: Fri, 03 Aug 2018 17:30:20 +0000
Message-ID: <44409.c410323065@nixpkgs.nixlore.dev>
In-Reply-To: <44409@nixpkgs.nixlore.dev>
References: <44409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44409#issuecomment-410323065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44409&attempt_id=76812812-5fde-4aac-9d87-b8520621589b)

The following builds were skipped because they don't evaluate on aarch64-linux: adb-sync

Partial log (click to expand)
```
Cannot nix-instantiate `adb-sync' because:
error: while evaluating the attribute 'buildInputs' of the derivation 'adb-sync-2016-08-31' at /var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/pkgs/stdenv/generic/make-derivation.nix:175:11:
while evaluating the attribute 'buildCommand' of the derivation 'android-sdk-25.2.5' at /var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/pkgs/stdenv/generic/make-derivation.nix:175:11:
while evaluating the attribute 'src' of the derivation 'android-platform-tools-r26.0.2' at /var/lib/gc-of-borg/nix-test-rs-31/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-31/pkgs/stdenv/generic/make-derivation.nix:175:11:
System aarch64-linux not supported!

```
