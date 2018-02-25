From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorevision: 1.20 -> 1.21
Date: Sun, 25 Feb 2018 11:33:20 +0000
Message-ID: <35525.c368302009@nixpkgs.nixlore.dev>
In-Reply-To: <35525@nixpkgs.nixlore.dev>
References: <35525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35525#issuecomment-368302009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35525&attempt_id=62e7d9b8-682a-469f-a085-fa8bc9a20378)

Partial log (click to expand)
```
install -m 644 autorevision.1.gz "/nix/store/jf531ii90f42j5w0igbx4qhwil2ppdsz-autorevision-1.21/share/man/man1/autorevision.1.gz"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jf531ii90f42j5w0igbx4qhwil2ppdsz-autorevision-1.21
gzipping man pages under /nix/store/jf531ii90f42j5w0igbx4qhwil2ppdsz-autorevision-1.21/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jf531ii90f42j5w0igbx4qhwil2ppdsz-autorevision-1.21/bin 
patching script interpreter paths in /nix/store/jf531ii90f42j5w0igbx4qhwil2ppdsz-autorevision-1.21
/nix/store/jf531ii90f42j5w0igbx4qhwil2ppdsz-autorevision-1.21/bin/autorevision: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-autorevision-1.21.drv-0 in /nix/store/jf531ii90f42j5w0igbx4qhwil2ppdsz-autorevision-1.21...
/nix/store/jf531ii90f42j5w0igbx4qhwil2ppdsz-autorevision-1.21
```
