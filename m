From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.ClusterSSH: init at 4.13.2
Date: Fri, 16 Nov 2018 10:42:51 +0000
Message-ID: <48857.c439354601@nixpkgs.nixlore.dev>
In-Reply-To: <48857@nixpkgs.nixlore.dev>
References: <48857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48857#issuecomment-439354601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48857&attempt_id=d3f3210e-91fd-416b-924f-83fb1abba537)

Attempted: perldevelPackages.ClusterSSH

Partial log (click to expand)
```
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5lm1nhd4pbf7mdmkpq6046h253iswayw-perl5.29.4-Tk-804.034/lib  /nix/store/5lm1nhd4pbf7mdmkpq6046h253iswayw-perl5.29.4-Tk-804.034/bin
patching script interpreter paths in /nix/store/5lm1nhd4pbf7mdmkpq6046h253iswayw-perl5.29.4-Tk-804.034
/nix/store/5lm1nhd4pbf7mdmkpq6046h253iswayw-perl5.29.4-Tk-804.034/lib/perl5/site_perl/5.29.4/darwin-2level/Tk/pTk/mkVFunc: interpreter directive changed from "/usr/bin/perl -w -I/nix/store/kmxhpslk6cfags1ql6x5w701j5slw05h-perl-5.29.4/lib/perl5/site_perl -I/nix/store/kmxhpslk6cfags1ql6x5w701j5slw05h-perl-5.29.4/lib/perl5/site_perl -I/nix/store/kmxhpslk6cfags1ql6x5w701j5slw05h-perl-5.29.4/lib/perl5/site_perl -I/nix/store/5lm1nhd4pbf7mdmkpq6046h253iswayw-perl5.29.4-Tk-804.034/lib/perl5/site_perl" to "/nix/store/kmxhpslk6cfags1ql6x5w701j5slw05h-perl-5.29.4/bin/perl -w -I/nix/store/kmxhpslk6cfags1ql6x5w701j5slw05h-perl-5.29.4/lib/perl5/site_perl -I/nix/store/kmxhpslk6cfags1ql6x5w701j5slw05h-perl-5.29.4/lib/perl5/site_perl -I/nix/store/kmxhpslk6cfags1ql6x5w701j5slw05h-perl-5.29.4/lib/perl5/site_perl -I/nix/store/5lm1nhd4pbf7mdmkpq6046h253iswayw-perl5.29.4-Tk-804.034/lib/perl5/site_perl"
/nix/store/5lm1nhd4pbf7mdmkpq6046h253iswayw-perl5.29.4-Tk-804.034/lib/perl5/site_perl/5.29.4/darwin-2level/Tk/pTk/Tcl-pTk: interpreter directive changed from "/usr/bin/perl -w -I/nix/store/kmxhpslk6cfags1ql6x5w701j5slw05h-perl-5.29.4/lib/perl5/site_perl -I/nix/store/kmxhpslk6cfags1ql6x5w701j5slw05h-perl-5.29.4/lib/perl5/site_perl -I/nix/store/kmxhpslk6cfags1ql6x5w701j5slw05h-perl-5.29.4/lib/perl5/site_perl -I/nix/store/5lm1nhd4pbf7mdmkpq6046h253iswayw-perl5.29.4-Tk-804.034/lib/perl5/site_perl" to "/nix/store/kmxhpslk6cfags1ql6x5w701j5slw05h-perl-5.29.4/bin/perl -w -I/nix/store/kmxhpslk6cfags1ql6x5w701j5slw05h-perl-5.29.4/lib/perl5/site_perl -I/nix/store/kmxhpslk6cfags1ql6x5w701j5slw05h-perl-5.29.4/lib/perl5/site_perl -I/nix/store/kmxhpslk6cfags1ql6x5w701j5slw05h-perl-5.29.4/lib/perl5/site_perl -I/nix/store/5lm1nhd4pbf7mdmkpq6046h253iswayw-perl5.29.4-Tk-804.034/lib/perl5/site_perl"
gzipping man pages under /nix/store/42b06ysckn8p0fn2aiyly8k9kq6fdm72-perl5.29.4-Tk-804.034-devdoc/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/42b06ysckn8p0fn2aiyly8k9kq6fdm72-perl5.29.4-Tk-804.034-devdoc
cannot build derivation '/nix/store/82mvf3ia7r6jfrfqch9sxvqjnlv6d6rn-perl5.29.4-App-ClusterSSH-4.13.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/82mvf3ia7r6jfrfqch9sxvqjnlv6d6rn-perl5.29.4-App-ClusterSSH-4.13.2.drv' failed
```
