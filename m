From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: 1.10.4 -> 1.11
Date: Sun, 04 Nov 2018 04:59:30 +0000
Message-ID: <49727.c435642433@nixpkgs.nixlore.dev>
In-Reply-To: <49727@nixpkgs.nixlore.dev>
References: <49727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49727#issuecomment-435642433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49727&attempt_id=4c7e4660-4f3a-45ed-903f-8b34a41668b2)

Attempted: jdupes

Partial log (click to expand)
```
install  -m 0644                jdupes.1 /nix/store/hjad3dl2hnirv5kicd02pzqa10bxw211-jdupes-1.11/share/man/man1/jdupes.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hjad3dl2hnirv5kicd02pzqa10bxw211-jdupes-1.11
shrinking /nix/store/hjad3dl2hnirv5kicd02pzqa10bxw211-jdupes-1.11/bin/jdupes
gzipping man pages under /nix/store/hjad3dl2hnirv5kicd02pzqa10bxw211-jdupes-1.11/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hjad3dl2hnirv5kicd02pzqa10bxw211-jdupes-1.11/bin
patching script interpreter paths in /nix/store/hjad3dl2hnirv5kicd02pzqa10bxw211-jdupes-1.11
checking for references to /build in /nix/store/hjad3dl2hnirv5kicd02pzqa10bxw211-jdupes-1.11...
/nix/store/hjad3dl2hnirv5kicd02pzqa10bxw211-jdupes-1.11
```
