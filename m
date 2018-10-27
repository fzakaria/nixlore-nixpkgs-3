From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: 1.9 -> 2.0
Date: Sat, 27 Oct 2018 06:05:06 +0000
Message-ID: <49216.c433594345@nixpkgs.nixlore.dev>
In-Reply-To: <49216@nixpkgs.nixlore.dev>
References: <49216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49216#issuecomment-433594345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49216&attempt_id=40738611-2233-441f-bb40-4bbda2175a2d)

Attempted: nnn

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5mq3gbakrp2vxxmqjij8hmawkig1vifw-nnn-2.0
shrinking /nix/store/5mq3gbakrp2vxxmqjij8hmawkig1vifw-nnn-2.0/bin/nnn
gzipping man pages under /nix/store/5mq3gbakrp2vxxmqjij8hmawkig1vifw-nnn-2.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5mq3gbakrp2vxxmqjij8hmawkig1vifw-nnn-2.0/bin
patching script interpreter paths in /nix/store/5mq3gbakrp2vxxmqjij8hmawkig1vifw-nnn-2.0
/nix/store/5mq3gbakrp2vxxmqjij8hmawkig1vifw-nnn-2.0/bin/nlay: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/5mq3gbakrp2vxxmqjij8hmawkig1vifw-nnn-2.0...
/nix/store/5mq3gbakrp2vxxmqjij8hmawkig1vifw-nnn-2.0
```
