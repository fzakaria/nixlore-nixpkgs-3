From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] x11vnc: 0.9.13 -> 0.9.15
Date: Tue, 16 Oct 2018 06:56:09 +0000
Message-ID: <48459.c430122617@nixpkgs.nixlore.dev>
In-Reply-To: <48459@nixpkgs.nixlore.dev>
References: <48459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48459#issuecomment-430122617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48459&attempt_id=ec4b1dda-4d5a-4e3c-a6b0-66a1881e4f3a)

Attempted: x11vnc

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n2bk13zpal77a51fgkc1wdplr199hiwq-x11vnc-0.9.15
shrinking /nix/store/n2bk13zpal77a51fgkc1wdplr199hiwq-x11vnc-0.9.15/bin/x11vnc
gzipping man pages under /nix/store/n2bk13zpal77a51fgkc1wdplr199hiwq-x11vnc-0.9.15/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n2bk13zpal77a51fgkc1wdplr199hiwq-x11vnc-0.9.15/bin
patching script interpreter paths in /nix/store/n2bk13zpal77a51fgkc1wdplr199hiwq-x11vnc-0.9.15
/nix/store/n2bk13zpal77a51fgkc1wdplr199hiwq-x11vnc-0.9.15/bin/Xdummy: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/n2bk13zpal77a51fgkc1wdplr199hiwq-x11vnc-0.9.15...
/nix/store/n2bk13zpal77a51fgkc1wdplr199hiwq-x11vnc-0.9.15
```
