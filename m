From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_rpm-ostree:_2018.5_=E2=86=92_2019.1?=
Date: Fri, 23 Nov 2018 14:30:23 +0000
Message-ID: <50953.c441254935@nixpkgs.nixlore.dev>
In-Reply-To: <50953@nixpkgs.nixlore.dev>
References: <50953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50953#issuecomment-441254935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50953&attempt_id=a4b14b2a-6847-45ad-a96b-23c49c869c11)

Attempted: rpm-ostree

Partial log (click to expand)
```

Caused by:
  Permission denied (os error 13)
make[2]: *** [Makefile:5287: /build/rpm-ostree-2018.9/target/release/librpmostree_rust.a] Error 101
make[2]: Leaving directory '/build/rpm-ostree-2018.9'
make[1]: *** [Makefile:4237: all-recursive] Error 1
make[1]: Leaving directory '/build/rpm-ostree-2018.9'
make: *** [Makefile:1762: all] Error 2
builder for '/nix/store/07gm6d9w3416qyjinhzgmj1n0rvpfwkh-rpm-ostree-2018.9.drv' failed with exit code 2
error: build of '/nix/store/07gm6d9w3416qyjinhzgmj1n0rvpfwkh-rpm-ostree-2018.9.drv' failed
```
