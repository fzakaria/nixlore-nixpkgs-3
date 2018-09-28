From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetail: 1.6.1 -> 1.6.4
Date: Fri, 28 Sep 2018 22:47:51 +0000
Message-ID: <47502.c425587059@nixpkgs.nixlore.dev>
In-Reply-To: <47502@nixpkgs.nixlore.dev>
References: <47502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47502#issuecomment-425587059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47502&attempt_id=b2536a1c-b037-4090-b6cc-c714b814ae1a)

Attempted: kubetail

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zp35gkhaxn2kyy60zpzkqxsyl9aij66k-kubetail-1.6.4
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zp35gkhaxn2kyy60zpzkqxsyl9aij66k-kubetail-1.6.4/bin
patching script interpreter paths in /nix/store/zp35gkhaxn2kyy60zpzkqxsyl9aij66k-kubetail-1.6.4
/nix/store/zp35gkhaxn2kyy60zpzkqxsyl9aij66k-kubetail-1.6.4/bin/kubetail: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/zp35gkhaxn2kyy60zpzkqxsyl9aij66k-kubetail-1.6.4...
/nix/store/zp35gkhaxn2kyy60zpzkqxsyl9aij66k-kubetail-1.6.4
```
