From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dnsdist: init module
Date: Sun, 18 Mar 2018 01:07:32 +0000
Message-ID: <37289.c373964815@nixpkgs.nixlore.dev>
In-Reply-To: <37289@nixpkgs.nixlore.dev>
References: <37289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37289#issuecomment-373964815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37289&attempt_id=467a6d2b-043c-4eab-b60e-65b4a5f63a50)

Attempted: dnsdist

The following builds were skipped because they don't evaluate on aarch64-linux: powerdns

Partial log (click to expand)
```
make[1]: Leaving directory '/build/dnsdist-1.2.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wanlm33rc5z3gi0cblkg0zg9qgn7vb2y-dnsdist-1.2.1
shrinking /nix/store/wanlm33rc5z3gi0cblkg0zg9qgn7vb2y-dnsdist-1.2.1/bin/dnsdist
gzipping man pages under /nix/store/wanlm33rc5z3gi0cblkg0zg9qgn7vb2y-dnsdist-1.2.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wanlm33rc5z3gi0cblkg0zg9qgn7vb2y-dnsdist-1.2.1/lib  /nix/store/wanlm33rc5z3gi0cblkg0zg9qgn7vb2y-dnsdist-1.2.1/bin
patching script interpreter paths in /nix/store/wanlm33rc5z3gi0cblkg0zg9qgn7vb2y-dnsdist-1.2.1
checking for references to /build in /nix/store/wanlm33rc5z3gi0cblkg0zg9qgn7vb2y-dnsdist-1.2.1...
/nix/store/wanlm33rc5z3gi0cblkg0zg9qgn7vb2y-dnsdist-1.2.1
```
