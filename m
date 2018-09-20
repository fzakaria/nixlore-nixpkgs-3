From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 18.08 -> 18.08.1
Date: Thu, 20 Sep 2018 16:21:48 +0000
Message-ID: <47006.c423245630@nixpkgs.nixlore.dev>
In-Reply-To: <47006@nixpkgs.nixlore.dev>
References: <47006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47006#issuecomment-423245630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47006&attempt_id=1a920f0d-603a-4078-8b15-6e4dd9cd6967)

Attempted: mediainfo

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/jhb1cppfhsppqjgklcghknss2dlmps2l-mediainfo-18.08.1/bin'
  /nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash ./libtool   --mode=install /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c mediainfo '/nix/store/jhb1cppfhsppqjgklcghknss2dlmps2l-mediainfo-18.08.1/bin'
libtool: install: /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c mediainfo /nix/store/jhb1cppfhsppqjgklcghknss2dlmps2l-mediainfo-18.08.1/bin/mediainfo
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/private/tmp/nix-build-mediainfo-18.08.1.drv-0/MediaInfo/Project/GNU/CLI'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jhb1cppfhsppqjgklcghknss2dlmps2l-mediainfo-18.08.1/bin
patching script interpreter paths in /nix/store/jhb1cppfhsppqjgklcghknss2dlmps2l-mediainfo-18.08.1
/nix/store/jhb1cppfhsppqjgklcghknss2dlmps2l-mediainfo-18.08.1
```
