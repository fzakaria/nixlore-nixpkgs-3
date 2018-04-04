From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb_lite: Fix
Date: Wed, 04 Apr 2018 01:39:02 +0000
Message-ID: <38415.c378452207@nixpkgs.nixlore.dev>
In-Reply-To: <38415@nixpkgs.nixlore.dev>
References: <38415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38415#issuecomment-378452207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38415&attempt_id=2193a82e-25d3-4283-aa2c-3217c8c83aca)

Attempted: rocksdb_lite

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h0bbb3prljsrsk58miq50xrn0b2y178m-rocksdb-5.10.3/lib
patching script interpreter paths in /nix/store/h0bbb3prljsrsk58miq50xrn0b2y178m-rocksdb-5.10.3
checking for references to /tmp/nix-build-rocksdb-5.10.3.drv-0 in /nix/store/h0bbb3prljsrsk58miq50xrn0b2y178m-rocksdb-5.10.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/720ahgsfxjxqsmr9nd7v9h9fhqg5m4mj-rocksdb-5.10.3-static
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/720ahgsfxjxqsmr9nd7v9h9fhqg5m4mj-rocksdb-5.10.3-static/lib
patching script interpreter paths in /nix/store/720ahgsfxjxqsmr9nd7v9h9fhqg5m4mj-rocksdb-5.10.3-static
checking for references to /tmp/nix-build-rocksdb-5.10.3.drv-0 in /nix/store/720ahgsfxjxqsmr9nd7v9h9fhqg5m4mj-rocksdb-5.10.3-static...
/nix/store/lkgb53pxif3x3sc0wmznfzc78h40m2xz-rocksdb-5.10.3-dev
```
