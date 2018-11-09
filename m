From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lynis: 2.6.9 -> 2.7.0
Date: Fri, 09 Nov 2018 18:13:04 +0000
Message-ID: <50045.c437446531@nixpkgs.nixlore.dev>
In-Reply-To: <50045@nixpkgs.nixlore.dev>
References: <50045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50045#issuecomment-437446531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50045&attempt_id=b1f79a7d-10ec-400e-b9e9-2b66daf11282)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/skjrrck2x0n9w9mnb1xins36m3s6xqsg-lynis-2.7.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/skjrrck2x0n9w9mnb1xins36m3s6xqsg-lynis-2.7.0/bin
patching script interpreter paths in /nix/store/skjrrck2x0n9w9mnb1xins36m3s6xqsg-lynis-2.7.0
/nix/store/skjrrck2x0n9w9mnb1xins36m3s6xqsg-lynis-2.7.0/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/skjrrck2x0n9w9mnb1xins36m3s6xqsg-lynis-2.7.0...
/nix/store/skjrrck2x0n9w9mnb1xins36m3s6xqsg-lynis-2.7.0
```
