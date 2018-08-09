From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remake: fix build with glibc2.27
Date: Thu, 09 Aug 2018 20:47:38 +0000
Message-ID: <44838.c411891678@nixpkgs.nixlore.dev>
In-Reply-To: <44838@nixpkgs.nixlore.dev>
References: <44838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44838#issuecomment-411891678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44838&attempt_id=448c30db-7d71-493c-b0d9-fd84ccd0abe3)

Attempted: remake

Partial log (click to expand)
```
make[1]: Leaving directory '/build/remake-4.1+dbg1.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mhrabhwnzhrflm4x9q1chwhl976k3v83-remake-4.1+dbg-1.1
/nix/store/mhrabhwnzhrflm4x9q1chwhl976k3v83-remake-4.1+dbg-1.1
shrinking /nix/store/mhrabhwnzhrflm4x9q1chwhl976k3v83-remake-4.1+dbg-1.1/bin/remake
gzipping man pages under /nix/store/mhrabhwnzhrflm4x9q1chwhl976k3v83-remake-4.1+dbg-1.1/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mhrabhwnzhrflm4x9q1chwhl976k3v83-remake-4.1+dbg-1.1/bin
patching script interpreter paths in /nix/store/mhrabhwnzhrflm4x9q1chwhl976k3v83-remake-4.1+dbg-1.1
checking for references to /build in /nix/store/mhrabhwnzhrflm4x9q1chwhl976k3v83-remake-4.1+dbg-1.1...
```
