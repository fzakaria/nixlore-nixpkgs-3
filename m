From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslscan: 1.11.11 -> 1.11.12
Date: Tue, 23 Oct 2018 16:41:30 +0000
Message-ID: <48897.c432325615@nixpkgs.nixlore.dev>
In-Reply-To: <48897@nixpkgs.nixlore.dev>
References: <48897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48897#issuecomment-432325615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48897&attempt_id=aa428f0d-0536-4cb3-b24c-402db2ca16a7)

Attempted: sslscan

Partial log (click to expand)
```
install -d /nix/store/igjkx74y3iih15mkyax70ivjl5s8iisk-sslscan-1.11.12/bin/;
install sslscan /nix/store/igjkx74y3iih15mkyax70ivjl5s8iisk-sslscan-1.11.12/bin/sslscan;
install -d /nix/store/igjkx74y3iih15mkyax70ivjl5s8iisk-sslscan-1.11.12/share/man/man1/;
install sslscan.1 /nix/store/igjkx74y3iih15mkyax70ivjl5s8iisk-sslscan-1.11.12/share/man/man1/sslscan.1;
post-installation fixup
gzipping man pages under /nix/store/igjkx74y3iih15mkyax70ivjl5s8iisk-sslscan-1.11.12/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/igjkx74y3iih15mkyax70ivjl5s8iisk-sslscan-1.11.12/bin
patching script interpreter paths in /nix/store/igjkx74y3iih15mkyax70ivjl5s8iisk-sslscan-1.11.12
/nix/store/igjkx74y3iih15mkyax70ivjl5s8iisk-sslscan-1.11.12
```
