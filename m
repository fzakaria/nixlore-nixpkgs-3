From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 0.4.0 -> 1.1.0
Date: Thu, 23 Aug 2018 19:31:35 +0000
Message-ID: <45511.c415543159@nixpkgs.nixlore.dev>
In-Reply-To: <45511@nixpkgs.nixlore.dev>
References: <45511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45511#issuecomment-415543159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45511&attempt_id=e0675a72-3619-47d8-81f7-92a3b8fd05bf)

Attempted: bats

Partial log (click to expand)
```
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/ixrd7fc6psd58z1608hl4d9bd2km91bx-bats-1.1.0/libexec  /nix/store/ixrd7fc6psd58z1608hl4d9bd2km91bx-bats-1.1.0/bin
patching script interpreter paths in /nix/store/ixrd7fc6psd58z1608hl4d9bd2km91bx-bats-1.1.0
/nix/store/ixrd7fc6psd58z1608hl4d9bd2km91bx-bats-1.1.0/bin/bats: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash"
/nix/store/ixrd7fc6psd58z1608hl4d9bd2km91bx-bats-1.1.0/libexec/bats-core/bats: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash"
/nix/store/ixrd7fc6psd58z1608hl4d9bd2km91bx-bats-1.1.0/libexec/bats-core/bats-exec-test: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash"
/nix/store/ixrd7fc6psd58z1608hl4d9bd2km91bx-bats-1.1.0/libexec/bats-core/bats-preprocess: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash"
/nix/store/ixrd7fc6psd58z1608hl4d9bd2km91bx-bats-1.1.0/libexec/bats-core/bats-format-tap-stream: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash"
/nix/store/ixrd7fc6psd58z1608hl4d9bd2km91bx-bats-1.1.0/libexec/bats-core/bats-exec-suite: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash"
/nix/store/ixrd7fc6psd58z1608hl4d9bd2km91bx-bats-1.1.0
```
