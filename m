From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrgcc: 5.4.0 -> 7.3.0
Date: Thu, 22 Mar 2018 17:17:28 +0000
Message-ID: <37633.c375387095@nixpkgs.nixlore.dev>
In-Reply-To: <37633@nixpkgs.nixlore.dev>
References: <37633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37633#issuecomment-375387095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37633&attempt_id=b43be367-1efe-4805-906d-87d6a02447ab)

Attempted: avrgcc

Partial log (click to expand)
```
gzipping man pages under /nix/store/w36mdymsixjp4gsqq676zzvvy4aawy1y-avr-gcc-7.3.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w36mdymsixjp4gsqq676zzvvy4aawy1y-avr-gcc-7.3.0/bin  /nix/store/w36mdymsixjp4gsqq676zzvvy4aawy1y-avr-gcc-7.3.0/libexec
patching script interpreter paths in /nix/store/w36mdymsixjp4gsqq676zzvvy4aawy1y-avr-gcc-7.3.0
/nix/store/w36mdymsixjp4gsqq676zzvvy4aawy1y-avr-gcc-7.3.0/libexec/gcc/avr/7.3.0/install-tools/mkinstalldirs: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/w36mdymsixjp4gsqq676zzvvy4aawy1y-avr-gcc-7.3.0/libexec/gcc/avr/7.3.0/install-tools/mkheaders: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/w36mdymsixjp4gsqq676zzvvy4aawy1y-avr-gcc-7.3.0/libexec/gcc/avr/7.3.0/install-tools/fixinc.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/w36mdymsixjp4gsqq676zzvvy4aawy1y-avr-gcc-7.3.0...
moving /nix/store/w36mdymsixjp4gsqq676zzvvy4aawy1y-avr-gcc-7.3.0/lib64/* to /nix/store/w36mdymsixjp4gsqq676zzvvy4aawy1y-avr-gcc-7.3.0/lib
/nix/store/w36mdymsixjp4gsqq676zzvvy4aawy1y-avr-gcc-7.3.0
```
