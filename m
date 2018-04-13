From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.4.13 -> 0.4.14
Date: Fri, 13 Apr 2018 04:37:17 +0000
Message-ID: <38828.c381020887@nixpkgs.nixlore.dev>
In-Reply-To: <38828@nixpkgs.nixlore.dev>
References: <38828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38828#issuecomment-381020887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38828&attempt_id=4da959f1-8450-466f-b20b-4b3c986f4b2e)

Attempted: ipfs

Partial log (click to expand)
```
/nix/store/yfj5y2939qvjdwzzg3jhjqraafxhplvx-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0300-docker-image.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/yfj5y2939qvjdwzzg3jhjqraafxhplvx-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0301-docker-migrate.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/yfj5y2939qvjdwzzg3jhjqraafxhplvx-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0400-api-security.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/yfj5y2939qvjdwzzg3jhjqraafxhplvx-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0410-api-add.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/yfj5y2939qvjdwzzg3jhjqraafxhplvx-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0500-issues-and-regressions-offline.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/yfj5y2939qvjdwzzg3jhjqraafxhplvx-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0600-issues-and-regressions-online.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/yfj5y2939qvjdwzzg3jhjqraafxhplvx-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/test/sharness/x0601-pin-fail-test.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/yfj5y2939qvjdwzzg3jhjqraafxhplvx-ipfs-0.4.14/share/go/src/github.com/ipfs/go-ipfs/test/sharness_test_coverage_helper.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/yfj5y2939qvjdwzzg3jhjqraafxhplvx-ipfs-0.4.14...
/nix/store/naa63n56n76831y9sdrd6z9g2wnqns09-ipfs-0.4.14-bin
```
