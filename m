From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 8.1.0 -> 8.2.1
Date: Fri, 24 Aug 2018 04:43:20 +0000
Message-ID: <45543.c415649312@nixpkgs.nixlore.dev>
In-Reply-To: <45543@nixpkgs.nixlore.dev>
References: <45543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45543#issuecomment-415649312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45543&attempt_id=1a4f43ce-f427-4d42-a3b2-dd18f3da3a46)

Attempted: qpdf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mhsyy7mbr2vrvbg2n4y6ljbzmn0jcaby-qpdf-8.2.1
shrinking /nix/store/mhsyy7mbr2vrvbg2n4y6ljbzmn0jcaby-qpdf-8.2.1/lib/libqpdf.so.21.2.1
shrinking /nix/store/mhsyy7mbr2vrvbg2n4y6ljbzmn0jcaby-qpdf-8.2.1/bin/qpdf
shrinking /nix/store/mhsyy7mbr2vrvbg2n4y6ljbzmn0jcaby-qpdf-8.2.1/bin/zlib-flate
gzipping man pages under /nix/store/mhsyy7mbr2vrvbg2n4y6ljbzmn0jcaby-qpdf-8.2.1/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/mhsyy7mbr2vrvbg2n4y6ljbzmn0jcaby-qpdf-8.2.1/lib  /nix/store/mhsyy7mbr2vrvbg2n4y6ljbzmn0jcaby-qpdf-8.2.1/bin
patching script interpreter paths in /nix/store/mhsyy7mbr2vrvbg2n4y6ljbzmn0jcaby-qpdf-8.2.1
checking for references to /build in /nix/store/mhsyy7mbr2vrvbg2n4y6ljbzmn0jcaby-qpdf-8.2.1...
/nix/store/mhsyy7mbr2vrvbg2n4y6ljbzmn0jcaby-qpdf-8.2.1
```
