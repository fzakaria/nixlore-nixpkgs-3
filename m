From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xercesc: 3.2.1 -> 3.2.2
Date: Thu, 20 Sep 2018 06:42:20 +0000
Message-ID: <46936.c423059196@nixpkgs.nixlore.dev>
In-Reply-To: <46936@nixpkgs.nixlore.dev>
References: <46936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46936#issuecomment-423059196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46936&attempt_id=03f0d97f-37d2-490c-9748-f84f9e84ce79)

Attempted: xercesc

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/237xj5ql9811dvc43fabynw646f3bmnx-xerces-c-3.2.2/lib/pkgconfig'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 xerces-c.pc '/nix/store/237xj5ql9811dvc43fabynw646f3bmnx-xerces-c-3.2.2/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-xerces-c-3.2.2.drv-0/xerces-c-3.2.2'
make[1]: Leaving directory '/private/tmp/nix-build-xerces-c-3.2.2.drv-0/xerces-c-3.2.2'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/237xj5ql9811dvc43fabynw646f3bmnx-xerces-c-3.2.2/lib  /nix/store/237xj5ql9811dvc43fabynw646f3bmnx-xerces-c-3.2.2/bin
patching script interpreter paths in /nix/store/237xj5ql9811dvc43fabynw646f3bmnx-xerces-c-3.2.2
/nix/store/237xj5ql9811dvc43fabynw646f3bmnx-xerces-c-3.2.2
```
