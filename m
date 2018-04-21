From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp2 => 1.24.0 + --enable-app
Date: Sat, 21 Apr 2018 20:35:15 +0000
Message-ID: <28376.c383327803@nixpkgs.nixlore.dev>
In-Reply-To: <28376@nixpkgs.nixlore.dev>
References: <28376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28376#issuecomment-383327803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.28376&attempt_id=c17eed64-3571-4e02-8f0d-2e22118cc599)

The following builds were skipped because they don't evaluate on x86_64-linux: nghttp2

Partial log (click to expand)
```
while evaluating the attribute 'C_INCLUDE_PATH' of the derivation 'python-2.7.14' at [1m/home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/pkgs/stdenv/generic/make-derivation.nix[0m:153:11:
while evaluating the attribute 'C_INCLUDE_PATH' at [1m/home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/pkgs/development/interpreters/python/cpython/2.7/default.nix[0m:162:5:
while evaluating 'makeSearchPathOutput' at [1m/home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/lib/strings.nix[0m:94:42, called from [1m/home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/pkgs/development/interpreters/python/cpython/2.7/default.nix[0m:162:22:
while evaluating 'makeSearchPath' at [1m/home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/lib/strings.nix[0m:84:28, called from [1m/home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/lib/strings.nix[0m:94:48:
while evaluating anonymous function at [1m/home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/lib/strings.nix[0m:85:32, called from undefined position:
while evaluating the attribute 'src' of the derivation 'db-5.3.28' at [1m/home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/pkgs/stdenv/generic/make-derivation.nix[0m:153:11:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'db-5.3.28.tar.gz' at [1m/home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/pkgs/stdenv/generic/make-derivation.nix[0m:153:11:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'curl-7.59.0' at [1m/home/ofborg/ofborg2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/builder-7c6f434c2/pkgs/stdenv/generic/make-derivation.nix[0m:153:11:
infinite recursion encountered, at undefined position

```
