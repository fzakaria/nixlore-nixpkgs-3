From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: update to 2018-08-16
Date: Thu, 23 Aug 2018 13:42:45 +0000
Message-ID: <45499.c415418427@nixpkgs.nixlore.dev>
In-Reply-To: <45499@nixpkgs.nixlore.dev>
References: <45499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45499#issuecomment-415418427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45499&attempt_id=619e6476-624b-43a3-a8b2-d5d0f184483a)

Attempted: bazel-deps

Partial log (click to expand)
```
INFO: 50 processes: 46 processwrapper-sandbox, 4 worker.
INFO: Build completed successfully, 92 total actions
INFO: Build completed successfully, 92 total actions
installing
post-installation fixup
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/9abpqmq32dcrpj015k05j42ay2xvfyyg-bazel-deps-2018-08-16/bin
patching script interpreter paths in /nix/store/9abpqmq32dcrpj015k05j42ay2xvfyyg-bazel-deps-2018-08-16
/nix/store/9abpqmq32dcrpj015k05j42ay2xvfyyg-bazel-deps-2018-08-16/bin/.gen_maven_deps.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash"
/nix/store/9abpqmq32dcrpj015k05j42ay2xvfyyg-bazel-deps-2018-08-16
```
