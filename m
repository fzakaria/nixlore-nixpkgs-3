From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 0.15.1 -> 0.15.2
Date: Fri, 13 Apr 2018 20:09:21 +0000
Message-ID: <38915.c381247993@nixpkgs.nixlore.dev>
In-Reply-To: <38915@nixpkgs.nixlore.dev>
References: <38915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38915#issuecomment-381247993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38915&attempt_id=1a87e024-0f34-4ed0-9736-4fe1ffd6d486)

The following builds were skipped because they don't evaluate on x86_64-linux: sway

Partial log (click to expand)
```
while evaluating the attribute ‘cc.nativeTools’ at /home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/pkgs/stdenv/generic/default.nix:137:14:
while evaluating ‘makeOverridable’ at /home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/lib/customisation.nix:72:24, called from /home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/pkgs/stdenv/linux/default.nix:90:19:
while evaluating anonymous function at /home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/pkgs/build-support/cc-wrapper/default.nix:8:1, called from /home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/lib/customisation.nix:74:12:
while evaluating the attribute ‘stdenv’ of the derivation ‘glibc-2.27’ at /home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute ‘defaultNativeBuildInputs’ of the derivation ‘bootstrap-stage2-stdenv-linux’ at /home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/pkgs/stdenv/generic/default.nix:72:14:
while evaluating the attribute ‘bintools’ of the derivation ‘bootstrap-stage2-gcc-wrapper’ at /home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute ‘expand-response-params’ of the derivation ‘binutils-wrapper-2.30’ at /home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute ‘src’ of the derivation ‘expand-response-params’ at /home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/pkgs/stdenv/generic/make-derivation.nix:148:11:
writing to file: No space left on device

```
