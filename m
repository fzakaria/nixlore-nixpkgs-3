From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Always apply Aarch64 patch
Date: Tue, 22 May 2018 18:30:46 +0000
Message-ID: <40930.c391094671@nixpkgs.nixlore.dev>
In-Reply-To: <40930@nixpkgs.nixlore.dev>
References: <40930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40930#issuecomment-391094671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40930&attempt_id=fc192e57-d9a5-4c13-90b5-d4946e984421)

Attempted: binutils

Partial log (click to expand)
```
unpacking sources
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pix6rl8c0197jbv1yq1r4j8djg3m993n-binutils-wrapper-2.30
checking for references to /build in /nix/store/pix6rl8c0197jbv1yq1r4j8djg3m993n-binutils-wrapper-2.30...
Using dynamic linker: '/nix/store/bgl62l4ly7xfsdwqp93cqw3kqbwchdrd-glibc-2.27/lib/ld-linux-x86-64.so.2'
/nix/store/pix6rl8c0197jbv1yq1r4j8djg3m993n-binutils-wrapper-2.30
```
