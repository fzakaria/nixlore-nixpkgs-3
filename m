From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socket_wrapper: 1.1.9 -> 1.2.1
Date: Sun, 18 Nov 2018 08:44:12 +0000
Message-ID: <50557.c439676857@nixpkgs.nixlore.dev>
In-Reply-To: <50557@nixpkgs.nixlore.dev>
References: <50557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50557#issuecomment-439676857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50557&attempt_id=89e0834e-ed30-4c01-a2cd-3a79c473a5b9)

Attempted: socket_wrapper

Partial log (click to expand)
```
-- Installing: /nix/store/n8qzk5q7rcp4ibwfj7sqg06wzjvg38cx-socket_wrapper-1.2.1/share/man/man1/socket_wrapper.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n8qzk5q7rcp4ibwfj7sqg06wzjvg38cx-socket_wrapper-1.2.1
shrinking /nix/store/n8qzk5q7rcp4ibwfj7sqg06wzjvg38cx-socket_wrapper-1.2.1/lib/libsocket_wrapper.so.0.1.11
gzipping man pages under /nix/store/n8qzk5q7rcp4ibwfj7sqg06wzjvg38cx-socket_wrapper-1.2.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n8qzk5q7rcp4ibwfj7sqg06wzjvg38cx-socket_wrapper-1.2.1/lib
patching script interpreter paths in /nix/store/n8qzk5q7rcp4ibwfj7sqg06wzjvg38cx-socket_wrapper-1.2.1
checking for references to /build in /nix/store/n8qzk5q7rcp4ibwfj7sqg06wzjvg38cx-socket_wrapper-1.2.1...
/nix/store/n8qzk5q7rcp4ibwfj7sqg06wzjvg38cx-socket_wrapper-1.2.1
```
