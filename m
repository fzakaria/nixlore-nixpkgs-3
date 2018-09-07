From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 18.05 -> 18.08
Date: Fri, 07 Sep 2018 00:37:53 +0000
Message-ID: <46245.c419284246@nixpkgs.nixlore.dev>
In-Reply-To: <46245@nixpkgs.nixlore.dev>
References: <46245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46245#issuecomment-419284246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46245&attempt_id=029a426a-586f-4e09-bb23-53553374cf81)

Attempted: mediainfo

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/i5cig0b0ih9nci0acqdvdyqjkgp6av8p-mediainfo-18.08/bin'
  /nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash ./libtool   --mode=install /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c mediainfo '/nix/store/i5cig0b0ih9nci0acqdvdyqjkgp6av8p-mediainfo-18.08/bin'
libtool: install: /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c mediainfo /nix/store/i5cig0b0ih9nci0acqdvdyqjkgp6av8p-mediainfo-18.08/bin/mediainfo
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/private/tmp/nix-build-mediainfo-18.08.drv-0/MediaInfo/Project/GNU/CLI'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i5cig0b0ih9nci0acqdvdyqjkgp6av8p-mediainfo-18.08/bin
patching script interpreter paths in /nix/store/i5cig0b0ih9nci0acqdvdyqjkgp6av8p-mediainfo-18.08
/nix/store/i5cig0b0ih9nci0acqdvdyqjkgp6av8p-mediainfo-18.08
```
