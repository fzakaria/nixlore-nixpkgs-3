From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils: 2.30 -> 2.31.1
Date: Sun, 28 Oct 2018 10:16:45 +0000
Message-ID: <49324.c433692205@nixpkgs.nixlore.dev>
In-Reply-To: <49324@nixpkgs.nixlore.dev>
References: <49324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49324#issuecomment-433692205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49324&attempt_id=5ac5ef50-18d9-4bd3-9509-e26c852dd6d7)

Attempted: binutils

Partial log (click to expand)
```
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xd2q4j6hg9p4s9yh86x7rw26pd3gwlf9-binutils-wrapper-2.31.1
checking for references to /build in /nix/store/xd2q4j6hg9p4s9yh86x7rw26pd3gwlf9-binutils-wrapper-2.31.1...
Using dynamic linker: '/nix/store/awhfcndqi51508kgbzr5wr08j2bgnxn1-glibc-2.27/lib/ld-linux-aarch64.so.1'
/nix/store/xd2q4j6hg9p4s9yh86x7rw26pd3gwlf9-binutils-wrapper-2.31.1
```
