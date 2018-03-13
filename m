From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] busybox: backport updates and proper sandbox shell configuration
Date: Tue, 13 Mar 2018 18:15:37 +0000
Message-ID: <36919.c372766397@nixpkgs.nixlore.dev>
In-Reply-To: <36919@nixpkgs.nixlore.dev>
References: <36919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36919#issuecomment-372766397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36919&attempt_id=4185ba2a-4302-44ac-82bc-7e712e255689)

Attempted: nixStable2, busybox

Partial log (click to expand)
```
running test tests/fetchMercurial.sh... [SKIP]
running test tests/signing.sh... [PASS]
running test tests/run.sh... [PASS]
running test tests/brotli.sh... [PASS]
running test tests/pure-eval.sh... [PASS]
running test tests/check.sh... [PASS]
running test tests/plugins.sh... [PASS]
All tests succeeded
/nix/store/6fsvrqg8l1gpy43q0rg5v5x17dvwagar-nix-2.0
/nix/store/3d215z28hvrmhglz35l9fxsg7cd61v7s-busybox-1.28.1
```
