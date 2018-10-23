From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslscan: 1.11.11 -> 1.11.12
Date: Tue, 23 Oct 2018 16:41:49 +0000
Message-ID: <48897.c432325722@nixpkgs.nixlore.dev>
In-Reply-To: <48897@nixpkgs.nixlore.dev>
References: <48897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48897#issuecomment-432325722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48897&attempt_id=1a9f9424-7f85-4eae-ac66-feb8a7dd9d41)

Attempted: sslscan

Partial log (click to expand)
```
install -D sslscan.1 /nix/store/m20zkqmbh5lq5jdiksxmni5j1hajki4h-sslscan-1.11.12/share/man/man1/sslscan.1;
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m20zkqmbh5lq5jdiksxmni5j1hajki4h-sslscan-1.11.12
shrinking /nix/store/m20zkqmbh5lq5jdiksxmni5j1hajki4h-sslscan-1.11.12/bin/sslscan
gzipping man pages under /nix/store/m20zkqmbh5lq5jdiksxmni5j1hajki4h-sslscan-1.11.12/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m20zkqmbh5lq5jdiksxmni5j1hajki4h-sslscan-1.11.12/bin
patching script interpreter paths in /nix/store/m20zkqmbh5lq5jdiksxmni5j1hajki4h-sslscan-1.11.12
checking for references to /build in /nix/store/m20zkqmbh5lq5jdiksxmni5j1hajki4h-sslscan-1.11.12...
/nix/store/m20zkqmbh5lq5jdiksxmni5j1hajki4h-sslscan-1.11.12
```
