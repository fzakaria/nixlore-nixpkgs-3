From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: fix pkg-config alias name
Date: Mon, 03 Sep 2018 22:16:37 +0000
Message-ID: <46016.c418199303@nixpkgs.nixlore.dev>
In-Reply-To: <46016@nixpkgs.nixlore.dev>
References: <46016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46016#issuecomment-418199303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46016&attempt_id=40018c02-ac44-44d4-ba2e-13d9726cdcec)

Attempted: openblas

Partial log (click to expand)
```
Install OK!
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p5fa0aqyd5bmlppsdsjzkfwn072d6kbv-openblas-0.3.1
shrinking /nix/store/p5fa0aqyd5bmlppsdsjzkfwn072d6kbv-openblas-0.3.1/lib/libopenblas_armv8p-r0.3.1.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p5fa0aqyd5bmlppsdsjzkfwn072d6kbv-openblas-0.3.1/lib  /nix/store/p5fa0aqyd5bmlppsdsjzkfwn072d6kbv-openblas-0.3.1/bin
patching script interpreter paths in /nix/store/p5fa0aqyd5bmlppsdsjzkfwn072d6kbv-openblas-0.3.1
checking for references to /build in /nix/store/p5fa0aqyd5bmlppsdsjzkfwn072d6kbv-openblas-0.3.1...
/nix/store/p5fa0aqyd5bmlppsdsjzkfwn072d6kbv-openblas-0.3.1
```
