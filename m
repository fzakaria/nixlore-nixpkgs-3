From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] busybox: backport updates and proper sandbox shell configuration
Date: Tue, 13 Mar 2018 18:11:27 +0000
Message-ID: <36919.c372764974@nixpkgs.nixlore.dev>
In-Reply-To: <36919@nixpkgs.nixlore.dev>
References: <36919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36919#issuecomment-372764974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36919&attempt_id=7477202d-4163-4450-a74e-a6d788eb8c3f)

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
/nix/store/26gw8hq3881fcy59zpynm0zxc2k8911y-nix-2.0
/nix/store/17fjxw3n80zm72lgkmbvhf50mcrly3mj-busybox-1.28.1
```
