From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: patch from upstream for libdl
Date: Sat, 31 Mar 2018 04:49:51 +0000
Message-ID: <38170.c377665993@nixpkgs.nixlore.dev>
In-Reply-To: <38170@nixpkgs.nixlore.dev>
References: <38170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38170#issuecomment-377665993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38170&attempt_id=d311c5dc-582f-42e3-82da-6336a2684872)

Attempted: libglvnd

Partial log (click to expand)
```
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c4fpjq06qcb84q5jq76dpb71pgmy72lk-libglvnd-1.0.0/lib
patching script interpreter paths in /nix/store/c4fpjq06qcb84q5jq76dpb71pgmy72lk-libglvnd-1.0.0
checking for references to /build in /nix/store/c4fpjq06qcb84q5jq76dpb71pgmy72lk-libglvnd-1.0.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/wd7m43z7xlbkmxjxraj3ax2bx632fkmq-libglvnd-1.0.0-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wd7m43z7xlbkmxjxraj3ax2bx632fkmq-libglvnd-1.0.0-dev/lib
patching script interpreter paths in /nix/store/wd7m43z7xlbkmxjxraj3ax2bx632fkmq-libglvnd-1.0.0-dev
checking for references to /build in /nix/store/wd7m43z7xlbkmxjxraj3ax2bx632fkmq-libglvnd-1.0.0-dev...
/nix/store/c4fpjq06qcb84q5jq76dpb71pgmy72lk-libglvnd-1.0.0
```
