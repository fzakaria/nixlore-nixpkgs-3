From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yices: 2.5.4 -> 2.6.0
Date: Wed, 11 Jul 2018 03:25:24 +0000
Message-ID: <43314.c404033099@nixpkgs.nixlore.dev>
In-Reply-To: <43314@nixpkgs.nixlore.dev>
References: <43314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43314#issuecomment-404033099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43314&attempt_id=e67771d3-b769-4141-9af2-8ec82a9bef56)

Attempted: yices

Partial log (click to expand)
```
/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c -m 664 build/x86_64-apple-darwin16.3.0-release/dist/include/* /nix/store/av8mg6nqj7fbil1yhb24nhhvk9zgr3hx-yices-2.6.0/include
/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c build/x86_64-apple-darwin16.3.0-release/dist/bin/* /nix/store/av8mg6nqj7fbil1yhb24nhhvk9zgr3hx-yices-2.6.0/bin
/nix/store/5q51r2d0xzs4hi8rb661drpf83mhm4b4-coreutils-8.29/bin/install -c build/x86_64-apple-darwin16.3.0-release/dist/lib/* /nix/store/av8mg6nqj7fbil1yhb24nhhvk9zgr3hx-yices-2.6.0/lib
(cd /nix/store/av8mg6nqj7fbil1yhb24nhhvk9zgr3hx-yices-2.6.0/lib && ln -s -f libyices.2.dylib libyices.dylib)
make[1]: Leaving directory '/private/tmp/nix-build-yices-2.6.0.drv-0/yices2-Yices-2.6.0'
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/av8mg6nqj7fbil1yhb24nhhvk9zgr3hx-yices-2.6.0/lib  /nix/store/av8mg6nqj7fbil1yhb24nhhvk9zgr3hx-yices-2.6.0/bin
patching script interpreter paths in /nix/store/av8mg6nqj7fbil1yhb24nhhvk9zgr3hx-yices-2.6.0
/nix/store/av8mg6nqj7fbil1yhb24nhhvk9zgr3hx-yices-2.6.0
```
