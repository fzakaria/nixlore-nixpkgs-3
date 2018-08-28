From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.6 -> 7.6.8
Date: Tue, 28 Aug 2018 14:19:34 +0000
Message-ID: <45708.c416602815@nixpkgs.nixlore.dev>
In-Reply-To: <45708@nixpkgs.nixlore.dev>
References: <45708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45708#issuecomment-416602815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45708&attempt_id=aa4c8734-4d4c-41c0-ae72-959a730ef795)

Attempted: boehmgc

Partial log (click to expand)
```
gzipping man pages under /nix/store/128k9g8hdik1ckajxd1hpp1qlcpkxql9-boehm-gc-7.6.8/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/128k9g8hdik1ckajxd1hpp1qlcpkxql9-boehm-gc-7.6.8/lib
patching script interpreter paths in /nix/store/128k9g8hdik1ckajxd1hpp1qlcpkxql9-boehm-gc-7.6.8
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g7kragrpdgqh3ykdz0s5rrd9fv2s4k5l-boehm-gc-7.6.8-dev/lib
patching script interpreter paths in /nix/store/g7kragrpdgqh3ykdz0s5rrd9fv2s4k5l-boehm-gc-7.6.8-dev
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/bld9z6xxz029fd5yh9ni97ngmv2mfy2x-boehm-gc-7.6.8-doc
/nix/store/128k9g8hdik1ckajxd1hpp1qlcpkxql9-boehm-gc-7.6.8
```
