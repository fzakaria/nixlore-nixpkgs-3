From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add licenses
Date: Mon, 10 Sep 2018 20:37:32 +0000
Message-ID: <46497.c420052280@nixpkgs.nixlore.dev>
In-Reply-To: <46497@nixpkgs.nixlore.dev>
References: <46497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46497#issuecomment-420052280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46497&attempt_id=06ddbecc-3160-4744-b48e-50ca37575fd6)

Attempted: webalizer

Partial log (click to expand)
```
/nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/install -c -m 644 sample.conf /nix/store/33iaccak89skksvsnx0r6padksn0458q-webalizer-2.23-05/etc/webalizer.conf.sample
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/33iaccak89skksvsnx0r6padksn0458q-webalizer-2.23-05
shrinking /nix/store/33iaccak89skksvsnx0r6padksn0458q-webalizer-2.23-05/bin/wcmgr
shrinking /nix/store/33iaccak89skksvsnx0r6padksn0458q-webalizer-2.23-05/bin/webalizer
gzipping man pages under /nix/store/33iaccak89skksvsnx0r6padksn0458q-webalizer-2.23-05/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/33iaccak89skksvsnx0r6padksn0458q-webalizer-2.23-05/bin
patching script interpreter paths in /nix/store/33iaccak89skksvsnx0r6padksn0458q-webalizer-2.23-05
checking for references to /build in /nix/store/33iaccak89skksvsnx0r6padksn0458q-webalizer-2.23-05...
```
