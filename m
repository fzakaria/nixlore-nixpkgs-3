From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: fix source tarball
Date: Mon, 26 Feb 2018 23:06:32 +0000
Message-ID: <35686.c368683566@nixpkgs.nixlore.dev>
In-Reply-To: <35686@nixpkgs.nixlore.dev>
References: <35686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35686#issuecomment-368683566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35686&attempt_id=a4d3a5aa-ef83-4a28-aa8f-a87e1760025e)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bww28i3z5w3n0swxk7k88jdxwwypdsnh-strace-4.21
shrinking /nix/store/bww28i3z5w3n0swxk7k88jdxwwypdsnh-strace-4.21/bin/strace
gzipping man pages under /nix/store/bww28i3z5w3n0swxk7k88jdxwwypdsnh-strace-4.21/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bww28i3z5w3n0swxk7k88jdxwwypdsnh-strace-4.21/bin 
patching script interpreter paths in /nix/store/bww28i3z5w3n0swxk7k88jdxwwypdsnh-strace-4.21
/nix/store/bww28i3z5w3n0swxk7k88jdxwwypdsnh-strace-4.21/bin/strace-log-merge: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/bww28i3z5w3n0swxk7k88jdxwwypdsnh-strace-4.21/bin/strace-graph: interpreter directive changed from "/usr/bin/perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-strace-4.21.drv-0 in /nix/store/bww28i3z5w3n0swxk7k88jdxwwypdsnh-strace-4.21...
/nix/store/bww28i3z5w3n0swxk7k88jdxwwypdsnh-strace-4.21
```
