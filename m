From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.ClusterSSH: init at 4.13.2
Date: Fri, 16 Nov 2018 09:06:09 +0000
Message-ID: <48857.c439327891@nixpkgs.nixlore.dev>
In-Reply-To: <48857@nixpkgs.nixlore.dev>
References: <48857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48857#issuecomment-439327891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48857&attempt_id=2cd59fc5-0ba7-4453-82d4-5503b745de97)

Attempted: perldevelPackages.ClusterSSH

Partial log (click to expand)
```
/nix/store/31ynnqhjxafdvinsvx45q7vxvkllgrqb-perl5.29.4-Tk-804.034/lib/perl5/site_perl/5.29.4/aarch64-linux-thread-multi/Tk/pTk/Tcl-pTk: interpreter directive changed from "/usr/bin/perl -w -I/nix/store/n22j0jdr8ka9f7x86x0s379mim8afgi5-perl-5.29.4/lib/perl5/site_perl -I/nix/store/n22j0jdr8ka9f7x86x0s379mim8afgi5-perl-5.29.4/lib/perl5/site_perl -I/nix/store/n22j0jdr8ka9f7x86x0s379mim8afgi5-perl-5.29.4/lib/perl5/site_perl -I/nix/store/31ynnqhjxafdvinsvx45q7vxvkllgrqb-perl5.29.4-Tk-804.034/lib/perl5/site_perl" to "/nix/store/n22j0jdr8ka9f7x86x0s379mim8afgi5-perl-5.29.4/bin/perl -w -I/nix/store/n22j0jdr8ka9f7x86x0s379mim8afgi5-perl-5.29.4/lib/perl5/site_perl -I/nix/store/n22j0jdr8ka9f7x86x0s379mim8afgi5-perl-5.29.4/lib/perl5/site_perl -I/nix/store/n22j0jdr8ka9f7x86x0s379mim8afgi5-perl-5.29.4/lib/perl5/site_perl -I/nix/store/31ynnqhjxafdvinsvx45q7vxvkllgrqb-perl5.29.4-Tk-804.034/lib/perl5/site_perl"
/nix/store/31ynnqhjxafdvinsvx45q7vxvkllgrqb-perl5.29.4-Tk-804.034/lib/perl5/site_perl/5.29.4/aarch64-linux-thread-multi/Tk/pTk/mkVFunc: interpreter directive changed from "/usr/bin/perl -w -I/nix/store/n22j0jdr8ka9f7x86x0s379mim8afgi5-perl-5.29.4/lib/perl5/site_perl -I/nix/store/n22j0jdr8ka9f7x86x0s379mim8afgi5-perl-5.29.4/lib/perl5/site_perl -I/nix/store/n22j0jdr8ka9f7x86x0s379mim8afgi5-perl-5.29.4/lib/perl5/site_perl -I/nix/store/31ynnqhjxafdvinsvx45q7vxvkllgrqb-perl5.29.4-Tk-804.034/lib/perl5/site_perl" to "/nix/store/n22j0jdr8ka9f7x86x0s379mim8afgi5-perl-5.29.4/bin/perl -w -I/nix/store/n22j0jdr8ka9f7x86x0s379mim8afgi5-perl-5.29.4/lib/perl5/site_perl -I/nix/store/n22j0jdr8ka9f7x86x0s379mim8afgi5-perl-5.29.4/lib/perl5/site_perl -I/nix/store/n22j0jdr8ka9f7x86x0s379mim8afgi5-perl-5.29.4/lib/perl5/site_perl -I/nix/store/31ynnqhjxafdvinsvx45q7vxvkllgrqb-perl5.29.4-Tk-804.034/lib/perl5/site_perl"
checking for references to /build in /nix/store/31ynnqhjxafdvinsvx45q7vxvkllgrqb-perl5.29.4-Tk-804.034...
shrinking RPATHs of ELF executables and libraries in /nix/store/hlzxixmfb9rpr90p8gh391zqhyj8k7bs-perl5.29.4-Tk-804.034-devdoc
gzipping man pages under /nix/store/hlzxixmfb9rpr90p8gh391zqhyj8k7bs-perl5.29.4-Tk-804.034-devdoc/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hlzxixmfb9rpr90p8gh391zqhyj8k7bs-perl5.29.4-Tk-804.034-devdoc
checking for references to /build in /nix/store/hlzxixmfb9rpr90p8gh391zqhyj8k7bs-perl5.29.4-Tk-804.034-devdoc...
cannot build derivation '/nix/store/bm5l0xi19zpg5hkhq8cm9j7h91jvg2rf-perl5.29.4-App-ClusterSSH-4.13.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/bm5l0xi19zpg5hkhq8cm9j7h91jvg2rf-perl5.29.4-App-ClusterSSH-4.13.2.drv' failed
```
