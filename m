From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamsmtp: fix build after linuxHeaders update to 4.15
Date: Mon, 05 Mar 2018 09:46:40 +0000
Message-ID: <36329.c370364419@nixpkgs.nixlore.dev>
In-Reply-To: <36329@nixpkgs.nixlore.dev>
References: <36329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36329#issuecomment-370364419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36329&attempt_id=4ca40fe9-dfb0-4715-888e-05ed804aa021)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i1758z53lmm8wqnir066frqbib8rjkps-clamsmtp-1.10
shrinking /nix/store/i1758z53lmm8wqnir066frqbib8rjkps-clamsmtp-1.10/sbin/clamsmtpd
gzipping man pages under /nix/store/i1758z53lmm8wqnir066frqbib8rjkps-clamsmtp-1.10/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i1758z53lmm8wqnir066frqbib8rjkps-clamsmtp-1.10/sbin 
patching script interpreter paths in /nix/store/i1758z53lmm8wqnir066frqbib8rjkps-clamsmtp-1.10
checking for references to /tmp/nix-build-clamsmtp-1.10.drv-0 in /nix/store/i1758z53lmm8wqnir066frqbib8rjkps-clamsmtp-1.10...
moving /nix/store/i1758z53lmm8wqnir066frqbib8rjkps-clamsmtp-1.10/sbin/* to /nix/store/i1758z53lmm8wqnir066frqbib8rjkps-clamsmtp-1.10/bin
/nix/store/i1758z53lmm8wqnir066frqbib8rjkps-clamsmtp-1.10
```
