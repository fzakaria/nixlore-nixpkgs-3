From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pptp: 1.9.0 -> 1.10.0
Date: Wed, 28 Feb 2018 03:29:44 +0000
Message-ID: <35974.c369109776@nixpkgs.nixlore.dev>
In-Reply-To: <35974@nixpkgs.nixlore.dev>
References: <35974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35974#issuecomment-369109776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35974&attempt_id=b0cddb3d-3ba4-4d47-a8de-596537dd6f97)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fg5s243j07wch18a51gi22ayyyq6l2wl-pptp-1.10.0
shrinking /nix/store/fg5s243j07wch18a51gi22ayyyq6l2wl-pptp-1.10.0/sbin/pptp
gzipping man pages under /nix/store/fg5s243j07wch18a51gi22ayyyq6l2wl-pptp-1.10.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fg5s243j07wch18a51gi22ayyyq6l2wl-pptp-1.10.0/sbin 
patching script interpreter paths in /nix/store/fg5s243j07wch18a51gi22ayyyq6l2wl-pptp-1.10.0
/nix/store/fg5s243j07wch18a51gi22ayyyq6l2wl-pptp-1.10.0/sbin/pptpsetup: interpreter directive changed from "/usr/bin/perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-pptp-1.10.0.drv-0 in /nix/store/fg5s243j07wch18a51gi22ayyyq6l2wl-pptp-1.10.0...
moving /nix/store/fg5s243j07wch18a51gi22ayyyq6l2wl-pptp-1.10.0/sbin/* to /nix/store/fg5s243j07wch18a51gi22ayyyq6l2wl-pptp-1.10.0/bin
/nix/store/fg5s243j07wch18a51gi22ayyyq6l2wl-pptp-1.10.0
```
