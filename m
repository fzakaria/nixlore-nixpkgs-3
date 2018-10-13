From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Sat, 13 Oct 2018 23:17:06 +0000
Message-ID: <48341.c429583038@nixpkgs.nixlore.dev>
In-Reply-To: <48341@nixpkgs.nixlore.dev>
References: <48341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48341#issuecomment-429583038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48341&attempt_id=d1ef0d69-5c23-4000-82f3-99b07c64c93d)

Attempted: zstd

Partial log (click to expand)
```
shrinking /nix/store/fwda85ywd7zl9a2j8yfxlc001r6pqv2r-zstd-1.3.6/lib/libzstd.so.1.3.6
shrinking /nix/store/fwda85ywd7zl9a2j8yfxlc001r6pqv2r-zstd-1.3.6/bin/zstd
gzipping man pages under /nix/store/fwda85ywd7zl9a2j8yfxlc001r6pqv2r-zstd-1.3.6/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fwda85ywd7zl9a2j8yfxlc001r6pqv2r-zstd-1.3.6/lib  /nix/store/fwda85ywd7zl9a2j8yfxlc001r6pqv2r-zstd-1.3.6/bin
patching script interpreter paths in /nix/store/fwda85ywd7zl9a2j8yfxlc001r6pqv2r-zstd-1.3.6
/nix/store/fwda85ywd7zl9a2j8yfxlc001r6pqv2r-zstd-1.3.6/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/fwda85ywd7zl9a2j8yfxlc001r6pqv2r-zstd-1.3.6/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fwda85ywd7zl9a2j8yfxlc001r6pqv2r-zstd-1.3.6...
/nix/store/fwda85ywd7zl9a2j8yfxlc001r6pqv2r-zstd-1.3.6
```
