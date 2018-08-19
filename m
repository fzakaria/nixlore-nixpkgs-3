From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Sun, 19 Aug 2018 14:11:48 +0000
Message-ID: <45013.c414130408@nixpkgs.nixlore.dev>
In-Reply-To: <45013@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#issuecomment-414130408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45013&attempt_id=06cd5695-e4b0-46bc-84a0-54df58190dbd)

Attempted: fflas-ffpack

Partial log (click to expand)
```
 /nix/store/llyw6zn8bhwj6zw6lzdlxyd25bk0bwn1-coreutils-8.29/bin/install -c -m 644 fflas-ffpack.pc '/nix/store/346mlds1v2kbg04xz3xgy86yklcxkdfj-fflas-ffpack-2.3.2/lib/pkgconfig'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/346mlds1v2kbg04xz3xgy86yklcxkdfj-fflas-ffpack-2.3.2
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/346mlds1v2kbg04xz3xgy86yklcxkdfj-fflas-ffpack-2.3.2/lib  /nix/store/346mlds1v2kbg04xz3xgy86yklcxkdfj-fflas-ffpack-2.3.2/bin
patching script interpreter paths in /nix/store/346mlds1v2kbg04xz3xgy86yklcxkdfj-fflas-ffpack-2.3.2
/nix/store/346mlds1v2kbg04xz3xgy86yklcxkdfj-fflas-ffpack-2.3.2/bin/fflas-ffpack-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/346mlds1v2kbg04xz3xgy86yklcxkdfj-fflas-ffpack-2.3.2...
```
