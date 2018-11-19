From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 11.3.1 -> 11.3.2
Date: Mon, 19 Nov 2018 07:42:39 +0000
Message-ID: <50680.c439798927@nixpkgs.nixlore.dev>
In-Reply-To: <50680@nixpkgs.nixlore.dev>
References: <50680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50680#issuecomment-439798927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50680&attempt_id=5a8af72a-0951-400a-bee4-19f0b41d6746)

Attempted: ntl

Partial log (click to expand)
```
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a5rrhhzi5rw46n1k54an5173jcjy04sv-ntl-11.3.2
shrinking /nix/store/a5rrhhzi5rw46n1k54an5173jcjy04sv-ntl-11.3.2/lib/libntl.so.39.0.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a5rrhhzi5rw46n1k54an5173jcjy04sv-ntl-11.3.2/lib
patching script interpreter paths in /nix/store/a5rrhhzi5rw46n1k54an5173jcjy04sv-ntl-11.3.2
checking for references to /build in /nix/store/a5rrhhzi5rw46n1k54an5173jcjy04sv-ntl-11.3.2...
/nix/store/a5rrhhzi5rw46n1k54an5173jcjy04sv-ntl-11.3.2
```
