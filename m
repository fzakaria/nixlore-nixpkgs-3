From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 1.1 -> 1.4
Date: Tue, 23 Oct 2018 10:03:55 +0000
Message-ID: <48570.c432183415@nixpkgs.nixlore.dev>
In-Reply-To: <48570@nixpkgs.nixlore.dev>
References: <48570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48570#issuecomment-432183415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48570&attempt_id=50f47ebd-7c41-4885-8b0e-9dcee3f704fe)

Attempted: buildah

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/c38xh1p0ha9d9jrx4gz8yfzgmr74545g-buildah-1.4-bin/bin
patching script interpreter paths in /nix/store/c38xh1p0ha9d9jrx4gz8yfzgmr74545g-buildah-1.4-bin
checking for references to /build in /nix/store/c38xh1p0ha9d9jrx4gz8yfzgmr74545g-buildah-1.4-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/s1w28ijg77h14696bnrschcib223vj6l-buildah-1.4-man
gzipping man pages under /nix/store/s1w28ijg77h14696bnrschcib223vj6l-buildah-1.4-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s1w28ijg77h14696bnrschcib223vj6l-buildah-1.4-man
checking for references to /build in /nix/store/s1w28ijg77h14696bnrschcib223vj6l-buildah-1.4-man...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/c38xh1p0ha9d9jrx4gz8yfzgmr74545g-buildah-1.4-bin
```
