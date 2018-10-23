From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.6 -> 1.0.7
Date: Tue, 23 Oct 2018 16:54:43 +0000
Message-ID: <48874.c432330389@nixpkgs.nixlore.dev>
In-Reply-To: <48874@nixpkgs.nixlore.dev>
References: <48874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48874#issuecomment-432330389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48874&attempt_id=75021a9f-59e4-4014-b1e6-57e543b553a8)

Attempted: brotli

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/l8gp5rip5vqy5wg7zpa87z1r1j2an6wr-brotli-1.0.7-dev
checking for references to /build in /nix/store/l8gp5rip5vqy5wg7zpa87z1r1j2an6wr-brotli-1.0.7-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/lk62cjj0259q5dzfp6w1l541jw3yfd6j-brotli-1.0.7-lib
shrinking /nix/store/lk62cjj0259q5dzfp6w1l541jw3yfd6j-brotli-1.0.7-lib/lib/libbrotlidec.so.1.0.7
shrinking /nix/store/lk62cjj0259q5dzfp6w1l541jw3yfd6j-brotli-1.0.7-lib/lib/libbrotlicommon.so.1.0.7
shrinking /nix/store/lk62cjj0259q5dzfp6w1l541jw3yfd6j-brotli-1.0.7-lib/lib/libbrotlienc.so.1.0.7
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lk62cjj0259q5dzfp6w1l541jw3yfd6j-brotli-1.0.7-lib/lib
patching script interpreter paths in /nix/store/lk62cjj0259q5dzfp6w1l541jw3yfd6j-brotli-1.0.7-lib
checking for references to /build in /nix/store/lk62cjj0259q5dzfp6w1l541jw3yfd6j-brotli-1.0.7-lib...
```
