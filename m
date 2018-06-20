From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: 1.7.1 -> 1.8.1
Date: Wed, 20 Jun 2018 12:10:21 +0000
Message-ID: <42299.c398726680@nixpkgs.nixlore.dev>
In-Reply-To: <42299@nixpkgs.nixlore.dev>
References: <42299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42299#issuecomment-398726680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42299&attempt_id=2a3b62f4-f9dd-4c0c-bf8a-22f69dca1715)

Attempted: gopass

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/bqp9426yf7zi7l48xf69sw6ryfy56snb-gopass-1.8.1-bin/bin
patching script interpreter paths in /nix/store/bqp9426yf7zi7l48xf69sw6ryfy56snb-gopass-1.8.1-bin
checking for references to /build in /nix/store/bqp9426yf7zi7l48xf69sw6ryfy56snb-gopass-1.8.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/ichl12fczl3ln3lxadmfz2qnsc4hq453-gopass-1.8.1
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ichl12fczl3ln3lxadmfz2qnsc4hq453-gopass-1.8.1
/nix/store/ichl12fczl3ln3lxadmfz2qnsc4hq453-gopass-1.8.1/share/go/src/github.com/gopasspw/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/ichl12fczl3ln3lxadmfz2qnsc4hq453-gopass-1.8.1/share/go/src/github.com/gopasspw/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ichl12fczl3ln3lxadmfz2qnsc4hq453-gopass-1.8.1...
/nix/store/bqp9426yf7zi7l48xf69sw6ryfy56snb-gopass-1.8.1-bin
```
