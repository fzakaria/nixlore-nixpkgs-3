From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.29.22 -> 14.29.26
Date: Tue, 16 Oct 2018 04:28:35 +0000
Message-ID: <48507.c430096830@nixpkgs.nixlore.dev>
In-Reply-To: <48507@nixpkgs.nixlore.dev>
References: <48507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48507#issuecomment-430096830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48507&attempt_id=b989afc8-37d8-4af8-9b64-d93c2250dadc)

Attempted: jmol

Partial log (click to expand)
```
  inflating: /nix/store/fgd1rarh6ac983lr94w2d8ncay34kdb6-jmol-14.29.26/share/jsmol/validation.htm
  inflating: /nix/store/fgd1rarh6ac983lr94w2d8ncay34kdb6-jmol-14.29.26/share/jsmol/vibrate.htm
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fgd1rarh6ac983lr94w2d8ncay34kdb6-jmol-14.29.26
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fgd1rarh6ac983lr94w2d8ncay34kdb6-jmol-14.29.26/bin
patching script interpreter paths in /nix/store/fgd1rarh6ac983lr94w2d8ncay34kdb6-jmol-14.29.26
/nix/store/fgd1rarh6ac983lr94w2d8ncay34kdb6-jmol-14.29.26/bin/jmol: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/fgd1rarh6ac983lr94w2d8ncay34kdb6-jmol-14.29.26/share/jmol/jmol.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fgd1rarh6ac983lr94w2d8ncay34kdb6-jmol-14.29.26...
```
