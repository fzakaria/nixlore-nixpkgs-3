From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omniorb: 4.2.0 -> 4.2.2
Date: Wed, 28 Feb 2018 02:28:59 +0000
Message-ID: <35930.c369099809@nixpkgs.nixlore.dev>
In-Reply-To: <35930@nixpkgs.nixlore.dev>
References: <35930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35930#issuecomment-369099809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35930&attempt_id=df00604e-6840-46ad-8208-52f11d4fe368)

Partial log (click to expand)
```
+ /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 0644 omniZIOP4.pc /nix/store/mq5qxv8wr0s7pr0569m6vj8iylhslcgr-omniorb-4.2.2/lib/pkgconfig
+ /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 0644 omniZIOPDynamic4.pc /nix/store/mq5qxv8wr0s7pr0569m6vj8iylhslcgr-omniorb-4.2.2/lib/pkgconfig
make[2]: Leaving directory '/private/tmp/nix-build-omniorb-4.2.2.drv-0/omniORB-4.2.2/contrib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-omniorb-4.2.2.drv-0/omniORB-4.2.2/contrib'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mq5qxv8wr0s7pr0569m6vj8iylhslcgr-omniorb-4.2.2/lib  /nix/store/mq5qxv8wr0s7pr0569m6vj8iylhslcgr-omniorb-4.2.2/bin
patching script interpreter paths in /nix/store/mq5qxv8wr0s7pr0569m6vj8iylhslcgr-omniorb-4.2.2
/nix/store/mq5qxv8wr0s7pr0569m6vj8iylhslcgr-omniorb-4.2.2/bin/omniidlrun.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/4llw0i5jbb7p5n0r58w9z0azqgx5wk09-python-2.7.14/bin/python"
/nix/store/mq5qxv8wr0s7pr0569m6vj8iylhslcgr-omniorb-4.2.2
```
