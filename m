From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm7
Date: Sun, 23 Sep 2018 18:58:42 +0000
Message-ID: <46888.c423839179@nixpkgs.nixlore.dev>
In-Reply-To: <46888@nixpkgs.nixlore.dev>
References: <46888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46888#issuecomment-423839179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46888&attempt_id=e0b6cfcf-7b68-470f-87b1-054478bc9ede)

Attempted: llvm-manpages

Partial log (click to expand)
```
-- Installing: /nix/store/zpxw1cw9aq20aq2pvzcn0p47vh33wlyc-llvm-manpages-5.0.2/share/man/man1/llvm-build.1
-- Installing: /nix/store/zpxw1cw9aq20aq2pvzcn0p47vh33wlyc-llvm-manpages-5.0.2/share/man/man1/lit.1
make: Leaving directory '/build/llvm/build/docs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zpxw1cw9aq20aq2pvzcn0p47vh33wlyc-llvm-manpages-5.0.2
gzipping man pages under /nix/store/zpxw1cw9aq20aq2pvzcn0p47vh33wlyc-llvm-manpages-5.0.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zpxw1cw9aq20aq2pvzcn0p47vh33wlyc-llvm-manpages-5.0.2
checking for references to /build in /nix/store/zpxw1cw9aq20aq2pvzcn0p47vh33wlyc-llvm-manpages-5.0.2...
/nix/store/zpxw1cw9aq20aq2pvzcn0p47vh33wlyc-llvm-manpages-5.0.2
```
