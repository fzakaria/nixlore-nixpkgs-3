From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 7.0.0 -> 7.1.1
Date: Tue, 13 Feb 2018 11:51:23 +0000
Message-ID: <34924.c365244617@nixpkgs.nixlore.dev>
In-Reply-To: <34924@nixpkgs.nixlore.dev>
References: <34924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34924#issuecomment-365244617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34924&attempt_id=d0aaae30-0d9d-443c-a0ed-a5fea93b283f)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g4pzxddbnpccqml3xmm296j7k2aj2wip-qpdf-7.1.1
shrinking /nix/store/g4pzxddbnpccqml3xmm296j7k2aj2wip-qpdf-7.1.1/bin/qpdf
shrinking /nix/store/g4pzxddbnpccqml3xmm296j7k2aj2wip-qpdf-7.1.1/bin/zlib-flate
shrinking /nix/store/g4pzxddbnpccqml3xmm296j7k2aj2wip-qpdf-7.1.1/lib/libqpdf.so.18.2.1
gzipping man pages under /nix/store/g4pzxddbnpccqml3xmm296j7k2aj2wip-qpdf-7.1.1/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g4pzxddbnpccqml3xmm296j7k2aj2wip-qpdf-7.1.1/lib  /nix/store/g4pzxddbnpccqml3xmm296j7k2aj2wip-qpdf-7.1.1/bin 
patching script interpreter paths in /nix/store/g4pzxddbnpccqml3xmm296j7k2aj2wip-qpdf-7.1.1
checking for references to /tmp/nix-build-qpdf-7.1.1.drv-0 in /nix/store/g4pzxddbnpccqml3xmm296j7k2aj2wip-qpdf-7.1.1...
/nix/store/g4pzxddbnpccqml3xmm296j7k2aj2wip-qpdf-7.1.1
```
