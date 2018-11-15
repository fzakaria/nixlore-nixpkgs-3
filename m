From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getdp: init at 3.0.4
Date: Thu, 15 Nov 2018 08:23:43 +0000
Message-ID: <49871.c438956547@nixpkgs.nixlore.dev>
In-Reply-To: <49871@nixpkgs.nixlore.dev>
References: <49871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49871#issuecomment-438956547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49871&attempt_id=0fc8f49b-0798-4f0a-8cc6-866fdc897ef0)

Attempted: getdp

Partial log (click to expand)
```
-- Installing: /nix/store/43mklrhc6c6by542912jrgj5x0qdw8m1-getdp-3.0.3/share/doc/getdp/templates/README.txt
-- Installing: /nix/store/43mklrhc6c6by542912jrgj5x0qdw8m1-getdp-3.0.3/share/man/man1/getdp.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/43mklrhc6c6by542912jrgj5x0qdw8m1-getdp-3.0.3
shrinking /nix/store/43mklrhc6c6by542912jrgj5x0qdw8m1-getdp-3.0.3/bin/getdp
gzipping man pages under /nix/store/43mklrhc6c6by542912jrgj5x0qdw8m1-getdp-3.0.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/43mklrhc6c6by542912jrgj5x0qdw8m1-getdp-3.0.3/bin
patching script interpreter paths in /nix/store/43mklrhc6c6by542912jrgj5x0qdw8m1-getdp-3.0.3
checking for references to /build in /nix/store/43mklrhc6c6by542912jrgj5x0qdw8m1-getdp-3.0.3...
```
