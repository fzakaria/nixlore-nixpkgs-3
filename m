From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Fri, 30 Nov 2018 01:38:34 +0000
Message-ID: <50212.c443059396@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-443059396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=1ce9a66d-dcfa-4ada-bc4c-8f5b4dbcf0ad)

Attempted: qemu, talloc

Partial log (click to expand)
```
checking for references to /build in /nix/store/5x6l8rqnyiing1xw9jli9i1xlp37fmm6-qemu-3.0.0...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
/nix/store/5x6l8rqnyiing1xw9jli9i1xlp37fmm6-qemu-3.0.0
/nix/store/frpy0161swf0aksaz1nsry4v10clxfks-talloc-2.1.14
```
