From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samtools-old: init at 0.1.19
Date: Fri, 02 Feb 2018 17:42:32 +0000
Message-ID: <34530.c362653898@nixpkgs.nixlore.dev>
In-Reply-To: <34530@nixpkgs.nixlore.dev>
References: <34530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34530#issuecomment-362653898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34530&attempt_id=none)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vh1va0nkzp5jgkrrgzy9vlrjkisz6pbx-samtools-0.1.19
shrinking /nix/store/vh1va0nkzp5jgkrrgzy9vlrjkisz6pbx-samtools-0.1.19/bin/samtools
gzipping man pages under /nix/store/vh1va0nkzp5jgkrrgzy9vlrjkisz6pbx-samtools-0.1.19/share/man/
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vh1va0nkzp5jgkrrgzy9vlrjkisz6pbx-samtools-0.1.19/bin
patching script interpreter paths in /nix/store/vh1va0nkzp5jgkrrgzy9vlrjkisz6pbx-samtools-0.1.19
checking for references to /build in /nix/store/vh1va0nkzp5jgkrrgzy9vlrjkisz6pbx-samtools-0.1.19...
/nix/store/vh1va0nkzp5jgkrrgzy9vlrjkisz6pbx-samtools-0.1.19
```
