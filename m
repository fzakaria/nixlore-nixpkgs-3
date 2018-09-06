From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.5.0 -> 6.7.0
Date: Thu, 06 Sep 2018 21:56:29 +0000
Message-ID: <46213.c419254282@nixpkgs.nixlore.dev>
In-Reply-To: <46213@nixpkgs.nixlore.dev>
References: <46213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46213#issuecomment-419254282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46213&attempt_id=f5d28282-1b52-43c6-a620-ef066b419864)

Attempted: pmd

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kzldszyw2jyax1d0j1kxq0syilavp4jr-pmd-6.7.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kzldszyw2jyax1d0j1kxq0syilavp4jr-pmd-6.7.0/lib  /nix/store/kzldszyw2jyax1d0j1kxq0syilavp4jr-pmd-6.7.0/bin
patching script interpreter paths in /nix/store/kzldszyw2jyax1d0j1kxq0syilavp4jr-pmd-6.7.0
/nix/store/kzldszyw2jyax1d0j1kxq0syilavp4jr-pmd-6.7.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/kzldszyw2jyax1d0j1kxq0syilavp4jr-pmd-6.7.0...
/nix/store/kzldszyw2jyax1d0j1kxq0syilavp4jr-pmd-6.7.0
```
