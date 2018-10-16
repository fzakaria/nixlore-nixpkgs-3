From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.8 -> 8.0.0
Date: Tue, 16 Oct 2018 12:23:37 +0000
Message-ID: <48560.c430216593@nixpkgs.nixlore.dev>
In-Reply-To: <48560@nixpkgs.nixlore.dev>
References: <48560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48560#issuecomment-430216593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48560&attempt_id=5f0cffab-4da7-4b2b-9290-41b00247bc98)

Attempted: boehmgc

Partial log (click to expand)
```
gzipping man pages under /nix/store/dbv4j6vwsikz8xzn0m22b48pzcxm70kv-boehm-gc-8.0.0/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dbv4j6vwsikz8xzn0m22b48pzcxm70kv-boehm-gc-8.0.0/lib
patching script interpreter paths in /nix/store/dbv4j6vwsikz8xzn0m22b48pzcxm70kv-boehm-gc-8.0.0
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qd4hd5s5x9gcj15gic8kskgmh23xza57-boehm-gc-8.0.0-dev/lib
patching script interpreter paths in /nix/store/qd4hd5s5x9gcj15gic8kskgmh23xza57-boehm-gc-8.0.0-dev
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/d60pb5syj5x3nvv4631xrd3cx3acangr-boehm-gc-8.0.0-doc
/nix/store/dbv4j6vwsikz8xzn0m22b48pzcxm70kv-boehm-gc-8.0.0
```
