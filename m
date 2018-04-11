From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeld: 1.8.0 -> 1.8.1
Date: Wed, 11 Apr 2018 18:34:47 +0000
Message-ID: <38772.c380552911@nixpkgs.nixlore.dev>
In-Reply-To: <38772@nixpkgs.nixlore.dev>
References: <38772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38772#issuecomment-380552911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38772&attempt_id=29f491d2-8f77-48e1-a212-446134f64318)

Attempted: babeld

Partial log (click to expand)
```
cp -f babeld.man /nix/store/cxhv97qdv3hxb8r2r6v06sxc44s1kpkq-babeld-1.8.1/share/man/man8/babeld.8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cxhv97qdv3hxb8r2r6v06sxc44s1kpkq-babeld-1.8.1
shrinking /nix/store/cxhv97qdv3hxb8r2r6v06sxc44s1kpkq-babeld-1.8.1/bin/babeld
gzipping man pages under /nix/store/cxhv97qdv3hxb8r2r6v06sxc44s1kpkq-babeld-1.8.1/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cxhv97qdv3hxb8r2r6v06sxc44s1kpkq-babeld-1.8.1/bin
patching script interpreter paths in /nix/store/cxhv97qdv3hxb8r2r6v06sxc44s1kpkq-babeld-1.8.1
checking for references to /build in /nix/store/cxhv97qdv3hxb8r2r6v06sxc44s1kpkq-babeld-1.8.1...
/nix/store/cxhv97qdv3hxb8r2r6v06sxc44s1kpkq-babeld-1.8.1
```
