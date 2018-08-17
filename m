From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.6.34 -> 0.6.35
Date: Fri, 17 Aug 2018 07:13:52 +0000
Message-ID: <45203.c413779020@nixpkgs.nixlore.dev>
In-Reply-To: <45203@nixpkgs.nixlore.dev>
References: <45203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45203#issuecomment-413779020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45203&attempt_id=568cd910-1884-4fdd-baf4-582aa01f9827)

Attempted: libsolv

Partial log (click to expand)
```
shrinking /nix/store/s4rlx8x24gvynv9gpkqgd20zv5p7m0vx-libsolv-0.6.35/bin/repo2solv
shrinking /nix/store/s4rlx8x24gvynv9gpkqgd20zv5p7m0vx-libsolv-0.6.35/bin/repomdxml2solv
shrinking /nix/store/s4rlx8x24gvynv9gpkqgd20zv5p7m0vx-libsolv-0.6.35/lib64/libsolvext.so.0
shrinking /nix/store/s4rlx8x24gvynv9gpkqgd20zv5p7m0vx-libsolv-0.6.35/lib64/libsolv.so.0
gzipping man pages under /nix/store/s4rlx8x24gvynv9gpkqgd20zv5p7m0vx-libsolv-0.6.35/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4rlx8x24gvynv9gpkqgd20zv5p7m0vx-libsolv-0.6.35/lib64  /nix/store/s4rlx8x24gvynv9gpkqgd20zv5p7m0vx-libsolv-0.6.35/bin
patching script interpreter paths in /nix/store/s4rlx8x24gvynv9gpkqgd20zv5p7m0vx-libsolv-0.6.35
checking for references to /build in /nix/store/s4rlx8x24gvynv9gpkqgd20zv5p7m0vx-libsolv-0.6.35...
moving /nix/store/s4rlx8x24gvynv9gpkqgd20zv5p7m0vx-libsolv-0.6.35/lib64/* to /nix/store/s4rlx8x24gvynv9gpkqgd20zv5p7m0vx-libsolv-0.6.35/lib
```
