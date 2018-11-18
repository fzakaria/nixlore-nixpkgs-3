From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyrus_sasl: 2.1.26 -> 2.1.27
Date: Sun, 18 Nov 2018 07:01:39 +0000
Message-ID: <50546.c439672351@nixpkgs.nixlore.dev>
In-Reply-To: <50546@nixpkgs.nixlore.dev>
References: <50546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50546#issuecomment-439672351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50546&attempt_id=6d9e767c-72e3-4671-937c-ea3ad2bb2dfe)

Attempted: cyrus_sasl

Partial log (click to expand)
```
gzipping man pages under /nix/store/cgbw9qax8k64i93484icy2f3dszc0c8a-cyrus-sasl-2.1.27-man/share/man/
/nix/store/6b5b8qvgqd40j0khlm6rx2zddj7jw5xr-cyrus-sasl-2.1.27-bin
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cgbw9qax8k64i93484icy2f3dszc0c8a-cyrus-sasl-2.1.27-man
checking for references to /build/ in /nix/store/cgbw9qax8k64i93484icy2f3dszc0c8a-cyrus-sasl-2.1.27-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/bfjv4zvszhldrd89gyhzrmszxfm7xgh9-cyrus-sasl-2.1.27-devdoc
gzipping man pages under /nix/store/bfjv4zvszhldrd89gyhzrmszxfm7xgh9-cyrus-sasl-2.1.27-devdoc/share/man/
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bfjv4zvszhldrd89gyhzrmszxfm7xgh9-cyrus-sasl-2.1.27-devdoc
checking for references to /build/ in /nix/store/bfjv4zvszhldrd89gyhzrmszxfm7xgh9-cyrus-sasl-2.1.27-devdoc...
```
