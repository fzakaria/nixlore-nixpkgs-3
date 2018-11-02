From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: 1.13.0 -> 1.14.0
Date: Fri, 02 Nov 2018 10:26:24 +0000
Message-ID: <49638.c435335346@nixpkgs.nixlore.dev>
In-Reply-To: <49638@nixpkgs.nixlore.dev>
References: <49638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49638#issuecomment-435335346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49638&attempt_id=50bb92fb-6c10-4c15-ae22-544bf38c0e95)

Attempted: mupdf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bm6dcgz4sk8r5x6wpmhqq5wk6gc2s05j-mupdf-1.14.0-man
gzipping man pages under /nix/store/bm6dcgz4sk8r5x6wpmhqq5wk6gc2s05j-mupdf-1.14.0-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bm6dcgz4sk8r5x6wpmhqq5wk6gc2s05j-mupdf-1.14.0-man
checking for references to /build in /nix/store/bm6dcgz4sk8r5x6wpmhqq5wk6gc2s05j-mupdf-1.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/82adx2nzf3m0v27yayr6lc1rry7wnwd0-mupdf-1.14.0-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/82adx2nzf3m0v27yayr6lc1rry7wnwd0-mupdf-1.14.0-doc
checking for references to /build in /nix/store/82adx2nzf3m0v27yayr6lc1rry7wnwd0-mupdf-1.14.0-doc...
/nix/store/9s6lkmc89d3qndwyd0v59h0lg2q8s7xg-mupdf-1.14.0-bin
```
