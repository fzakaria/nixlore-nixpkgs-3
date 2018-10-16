From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebank: 5.2.1 -> 5.2.2
Date: Tue, 16 Oct 2018 05:02:19 +0000
Message-ID: <48502.c430101623@nixpkgs.nixlore.dev>
In-Reply-To: <48502@nixpkgs.nixlore.dev>
References: <48502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48502#issuecomment-430101623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48502&attempt_id=01778889-59c7-4684-9091-303e55d2f136)

Attempted: homebank

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/qhbk4y1qaxpbj5i7ma6kh2nv9fh1ynn4-homebank-5.2.2/bin/homebank
shrinking RPATHs of ELF executables and libraries in /nix/store/qhbk4y1qaxpbj5i7ma6kh2nv9fh1ynn4-homebank-5.2.2
shrinking /nix/store/qhbk4y1qaxpbj5i7ma6kh2nv9fh1ynn4-homebank-5.2.2/bin/.homebank-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qhbk4y1qaxpbj5i7ma6kh2nv9fh1ynn4-homebank-5.2.2/bin
patching script interpreter paths in /nix/store/qhbk4y1qaxpbj5i7ma6kh2nv9fh1ynn4-homebank-5.2.2
checking for references to /build in /nix/store/qhbk4y1qaxpbj5i7ma6kh2nv9fh1ynn4-homebank-5.2.2...
/nix/store/qhbk4y1qaxpbj5i7ma6kh2nv9fh1ynn4-homebank-5.2.2
```
