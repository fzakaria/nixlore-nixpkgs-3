From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp2 => 1.24.0 + --enable-app
Date: Sat, 21 Apr 2018 20:35:28 +0000
Message-ID: <28376.c383327815@nixpkgs.nixlore.dev>
In-Reply-To: <28376@nixpkgs.nixlore.dev>
References: <28376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28376#issuecomment-383327815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.28376&attempt_id=8858c9ac-6c83-4ba3-a149-1ec5fef962b7)

The following builds were skipped because they don't evaluate on aarch64-linux: nghttp2

Partial log (click to expand)
```
while evaluating the attribute 'C_INCLUDE_PATH' of the derivation 'python-2.7.14' at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/stdenv/generic/make-derivation.nix[0m:153:11:
while evaluating the attribute 'C_INCLUDE_PATH' at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/development/interpreters/python/cpython/2.7/default.nix[0m:162:5:
while evaluating 'makeSearchPathOutput' at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/lib/strings.nix[0m:94:42, called from [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/development/interpreters/python/cpython/2.7/default.nix[0m:162:22:
while evaluating 'makeSearchPath' at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/lib/strings.nix[0m:84:28, called from [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/lib/strings.nix[0m:94:48:
while evaluating anonymous function at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/lib/strings.nix[0m:85:32, called from undefined position:
while evaluating the attribute 'patches' of the derivation 'libffi-3.2.1' at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/stdenv/generic/make-derivation.nix[0m:153:11:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'libffi-aarch64-rhbz1174037.patch' at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/stdenv/generic/make-derivation.nix[0m:153:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'curl-7.59.0' at [1m/var/lib/gc-of-borg/nix-test-rs-14/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-14/pkgs/stdenv/generic/make-derivation.nix[0m:153:11:
infinite recursion encountered, at undefined position

```
