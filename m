From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetail: 1.6.4 -> 1.6.5
Date: Mon, 19 Nov 2018 12:25:47 +0000
Message-ID: <50714.c439876177@nixpkgs.nixlore.dev>
In-Reply-To: <50714@nixpkgs.nixlore.dev>
References: <50714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50714#issuecomment-439876177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50714&attempt_id=e5233124-e1b3-49c2-b541-cc1c9803c107)

Attempted: kubetail

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kjqgn1avggcdllhzxpi5jm7hy0wkm4y0-kubetail-1.6.5
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kjqgn1avggcdllhzxpi5jm7hy0wkm4y0-kubetail-1.6.5/bin
patching script interpreter paths in /nix/store/kjqgn1avggcdllhzxpi5jm7hy0wkm4y0-kubetail-1.6.5
/nix/store/kjqgn1avggcdllhzxpi5jm7hy0wkm4y0-kubetail-1.6.5/bin/kubetail: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/kjqgn1avggcdllhzxpi5jm7hy0wkm4y0-kubetail-1.6.5...
/nix/store/kjqgn1avggcdllhzxpi5jm7hy0wkm4y0-kubetail-1.6.5
```
