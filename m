From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrgcc: 5.4.0 -> 7.3.0
Date: Thu, 22 Mar 2018 17:09:29 +0000
Message-ID: <37633.c375384328@nixpkgs.nixlore.dev>
In-Reply-To: <37633@nixpkgs.nixlore.dev>
References: <37633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37633#issuecomment-375384328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37633&attempt_id=e8f1ff23-e6a6-4e38-9b0d-35e70f85dd90)

Attempted: avrgcc

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-avr-gcc-7.3.0.drv-0/gcc-7.3.0/gcc-build'
post-installation fixup
gzipping man pages under /nix/store/vb998ici2fdp0p1jhi5mp6716ryrpwpi-avr-gcc-7.3.0/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vb998ici2fdp0p1jhi5mp6716ryrpwpi-avr-gcc-7.3.0/bin  /nix/store/vb998ici2fdp0p1jhi5mp6716ryrpwpi-avr-gcc-7.3.0/libexec
patching script interpreter paths in /nix/store/vb998ici2fdp0p1jhi5mp6716ryrpwpi-avr-gcc-7.3.0
/nix/store/vb998ici2fdp0p1jhi5mp6716ryrpwpi-avr-gcc-7.3.0/libexec/gcc/avr/7.3.0/install-tools/fixinc.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/vb998ici2fdp0p1jhi5mp6716ryrpwpi-avr-gcc-7.3.0/libexec/gcc/avr/7.3.0/install-tools/mkheaders: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/vb998ici2fdp0p1jhi5mp6716ryrpwpi-avr-gcc-7.3.0/libexec/gcc/avr/7.3.0/install-tools/mkinstalldirs: interpreter directive changed from " /bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/vb998ici2fdp0p1jhi5mp6716ryrpwpi-avr-gcc-7.3.0
```
