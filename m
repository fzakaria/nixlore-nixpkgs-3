From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeld: 1.8.0 -> 1.8.1
Date: Wed, 11 Apr 2018 18:33:54 +0000
Message-ID: <38772.c380552622@nixpkgs.nixlore.dev>
In-Reply-To: <38772@nixpkgs.nixlore.dev>
References: <38772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38772#issuecomment-380552622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38772&attempt_id=adb54275-5955-473b-929f-c948ed26209e)

Attempted: babeld

Partial log (click to expand)
```
cp -f babeld.man /nix/store/j81blmvh73cbd6ymkg6z25gb9nx2ilks-babeld-1.8.1/share/man/man8/babeld.8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j81blmvh73cbd6ymkg6z25gb9nx2ilks-babeld-1.8.1
shrinking /nix/store/j81blmvh73cbd6ymkg6z25gb9nx2ilks-babeld-1.8.1/bin/babeld
gzipping man pages under /nix/store/j81blmvh73cbd6ymkg6z25gb9nx2ilks-babeld-1.8.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j81blmvh73cbd6ymkg6z25gb9nx2ilks-babeld-1.8.1/bin
patching script interpreter paths in /nix/store/j81blmvh73cbd6ymkg6z25gb9nx2ilks-babeld-1.8.1
checking for references to /tmp/nix-build-babeld-1.8.1.drv-0 in /nix/store/j81blmvh73cbd6ymkg6z25gb9nx2ilks-babeld-1.8.1...
/nix/store/j81blmvh73cbd6ymkg6z25gb9nx2ilks-babeld-1.8.1
```
