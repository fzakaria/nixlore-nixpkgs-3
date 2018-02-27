From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib: 1.2.15.3 -> 3.1
Date: Tue, 27 Feb 2018 02:51:24 +0000
Message-ID: <35697.c368729118@nixpkgs.nixlore.dev>
In-Reply-To: <35697@nixpkgs.nixlore.dev>
References: <35697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35697#issuecomment-368729118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35697&attempt_id=24f067ad-969e-42d4-8ffc-8e726b767722)

Partial log (click to expand)
```
shrinking /nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi/auto/Hamlib/Hamlib.so
shrinking /nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/lib/libhamlib++.so.2.1.1
shrinking /nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/lib/tcl/Hamlib/hamlibtcl-3.1.so
shrinking /nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/lib/libhamlib.so.2.1.1
gzipping man pages under /nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/lib  /nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/bin 
patching script interpreter paths in /nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1
/nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi/perltest.pl: interpreter directive changed from "/usr/bin/perl -Iblib/arch -Iblib/lib" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl -Iblib/arch -Iblib/lib"
checking for references to /tmp/nix-build-hamlib-3.1.drv-0 in /nix/store/wv8sl7563h0n3z3qisdb19a8257d6q2w-hamlib-3.1...
```
