From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: Fix darwin build
Date: Tue, 11 Sep 2018 22:25:04 +0000
Message-ID: <46551.c420446849@nixpkgs.nixlore.dev>
In-Reply-To: <46551@nixpkgs.nixlore.dev>
References: <46551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46551#issuecomment-420446849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46551&attempt_id=81f51cc8-5c2d-4a96-b7db-1566252a83e0)

Attempted: scs

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pn5ch22f4fmdb8r9lsaws6xbbhiw4gs2-scs-2.0.2
shrinking /nix/store/pn5ch22f4fmdb8r9lsaws6xbbhiw4gs2-scs-2.0.2/lib/libscsindir.so
shrinking /nix/store/pn5ch22f4fmdb8r9lsaws6xbbhiw4gs2-scs-2.0.2/lib/libscsdir.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pn5ch22f4fmdb8r9lsaws6xbbhiw4gs2-scs-2.0.2/lib
patching script interpreter paths in /nix/store/pn5ch22f4fmdb8r9lsaws6xbbhiw4gs2-scs-2.0.2
checking for references to /build in /nix/store/pn5ch22f4fmdb8r9lsaws6xbbhiw4gs2-scs-2.0.2...
/nix/store/pn5ch22f4fmdb8r9lsaws6xbbhiw4gs2-scs-2.0.2
```
