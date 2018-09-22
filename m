From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvtm: refactor (fix on darwin)
Date: Sat, 22 Sep 2018 14:14:37 +0000
Message-ID: <47103.c423747052@nixpkgs.nixlore.dev>
In-Reply-To: <47103@nixpkgs.nixlore.dev>
References: <47103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47103#issuecomment-423747052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47103&attempt_id=849c3490-4ecf-4b7a-ad8c-82b3726a6135)

Attempted: dvtm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hs218pxc6npnff31b6plwb69c5ha62py-dvtm-0.15
shrinking /nix/store/hs218pxc6npnff31b6plwb69c5ha62py-dvtm-0.15/bin/dvtm
gzipping man pages under /nix/store/hs218pxc6npnff31b6plwb69c5ha62py-dvtm-0.15/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hs218pxc6npnff31b6plwb69c5ha62py-dvtm-0.15/bin
patching script interpreter paths in /nix/store/hs218pxc6npnff31b6plwb69c5ha62py-dvtm-0.15
/nix/store/hs218pxc6npnff31b6plwb69c5ha62py-dvtm-0.15/bin/dvtm-status: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hs218pxc6npnff31b6plwb69c5ha62py-dvtm-0.15...
/nix/store/hs218pxc6npnff31b6plwb69c5ha62py-dvtm-0.15
```
