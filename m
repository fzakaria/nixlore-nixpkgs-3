From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: add zlib dep for compression support
Date: Sat, 29 Sep 2018 04:15:07 +0000
Message-ID: <47508.c425614329@nixpkgs.nixlore.dev>
In-Reply-To: <47508@nixpkgs.nixlore.dev>
References: <47508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47508#issuecomment-425614329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47508&attempt_id=8836f940-f30f-473e-949c-31ed30f856c0)

Attempted: isync

Partial log (click to expand)
```
shrinking /nix/store/z3izphpajj1g2v3zrqv6abkkaik8ilvq-isync-1.3.0/bin/mdconvert
shrinking /nix/store/z3izphpajj1g2v3zrqv6abkkaik8ilvq-isync-1.3.0/bin/mbsync
shrinking /nix/store/z3izphpajj1g2v3zrqv6abkkaik8ilvq-isync-1.3.0/bin/isync
gzipping man pages under /nix/store/z3izphpajj1g2v3zrqv6abkkaik8ilvq-isync-1.3.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z3izphpajj1g2v3zrqv6abkkaik8ilvq-isync-1.3.0/bin
patching script interpreter paths in /nix/store/z3izphpajj1g2v3zrqv6abkkaik8ilvq-isync-1.3.0
/nix/store/z3izphpajj1g2v3zrqv6abkkaik8ilvq-isync-1.3.0/bin/mbsync-get-cert: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/z3izphpajj1g2v3zrqv6abkkaik8ilvq-isync-1.3.0...
/nix/store/z3izphpajj1g2v3zrqv6abkkaik8ilvq-isync-1.3.0
```
