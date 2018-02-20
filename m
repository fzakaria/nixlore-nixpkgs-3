From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cram: fix tests
Date: Tue, 20 Feb 2018 19:41:07 +0000
Message-ID: <35191.c367094963@nixpkgs.nixlore.dev>
In-Reply-To: <35191@nixpkgs.nixlore.dev>
References: <35191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35191#issuecomment-367094963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35191&attempt_id=4b0883b3-c473-46f0-bae5-81361c01aec5)

Partial log (click to expand)
```
checking for references to /tmp/nix-build-python3.6-cram-0.7.drv-0 in /nix/store/82dbs7v34vr2wf8akmnn8rmh2b2xaa88-python3.6-cram-0.7...
running install tests
wrapping `/nix/store/82dbs7v34vr2wf8akmnn8rmh2b2xaa88-python3.6-cram-0.7/bin/cram'...
running install tests
...s..s...ss...ss..
# Ran 11 tests, 3 skipped, 0 failed.
...
# Ran 11 tests, 3 skipped, 0 failed.
/nix/store/xynd8v7p45nhr0gkd44hvsffbd81dai3-python2.7-cram-0.7
/nix/store/82dbs7v34vr2wf8akmnn8rmh2b2xaa88-python3.6-cram-0.7
```
