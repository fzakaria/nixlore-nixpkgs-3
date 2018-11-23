From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_rpm-ostree:_2018.5_=E2=86=92_2019.1?=
Date: Fri, 23 Nov 2018 14:28:18 +0000
Message-ID: <50953.c441254295@nixpkgs.nixlore.dev>
In-Reply-To: <50953@nixpkgs.nixlore.dev>
References: <50953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50953#issuecomment-441254295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50953&attempt_id=afc67593-6426-4dcd-90bd-95a1b32d6acb)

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
builder for '/nix/store/awsfy5q2br2v1a9sir79bq44qajg60k4-rpm-ostree-2018.9.drv' failed with exit code 2
error: build of '/nix/store/awsfy5q2br2v1a9sir79bq44qajg60k4-rpm-ostree-2018.9.drv' failed
```
