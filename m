From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byacc: 20170709 -> 20180510
Date: Mon, 14 May 2018 13:01:27 +0000
Message-ID: <40499.c388808165@nixpkgs.nixlore.dev>
In-Reply-To: <40499@nixpkgs.nixlore.dev>
References: <40499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40499#issuecomment-388808165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40499&attempt_id=c097c682-f3bb-453a-a1d4-0b3bc8218c3b)

Attempted: byacc

Partial log (click to expand)
```
mkdir -p /nix/store/007a2iam04iav56ss8bsfjxb45x44rdm-byacc-20180510/bin
mkdir -p /nix/store/007a2iam04iav56ss8bsfjxb45x44rdm-byacc-20180510/share/man/man1
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c yacc /nix/store/007a2iam04iav56ss8bsfjxb45x44rdm-byacc-20180510/bin/`echo yacc        | sed 's/$//'       |sed 's,x,x,'|sed 's/$//'`
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 ./yacc.1 /nix/store/007a2iam04iav56ss8bsfjxb45x44rdm-byacc-20180510/share/man/man1/`echo yacc.1| sed 's/1$//'|sed 's,x,x,'|sed 's/$/1/'`
post-installation fixup
gzipping man pages under /nix/store/007a2iam04iav56ss8bsfjxb45x44rdm-byacc-20180510/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/007a2iam04iav56ss8bsfjxb45x44rdm-byacc-20180510/bin
patching script interpreter paths in /nix/store/007a2iam04iav56ss8bsfjxb45x44rdm-byacc-20180510
/nix/store/007a2iam04iav56ss8bsfjxb45x44rdm-byacc-20180510
```
