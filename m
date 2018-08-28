From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Tue, 28 Aug 2018 16:29:44 +0000
Message-ID: <45432.c416652732@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416652732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=6d4cb796-8502-4538-babb-787cb6fdac8a)

Attempted: texlive.bin.xindy, biber

Partial log (click to expand)
```
shrinking /nix/store/b7f2wc9i53br44jqd39bk7m13b3vg2vr-texlive-xindy.bin-2018/bin/tex2xindy
gzipping man pages under /nix/store/b7f2wc9i53br44jqd39bk7m13b3vg2vr-texlive-xindy.bin-2018/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b7f2wc9i53br44jqd39bk7m13b3vg2vr-texlive-xindy.bin-2018/lib  /nix/store/b7f2wc9i53br44jqd39bk7m13b3vg2vr-texlive-xindy.bin-2018/bin
patching script interpreter paths in /nix/store/b7f2wc9i53br44jqd39bk7m13b3vg2vr-texlive-xindy.bin-2018
/nix/store/b7f2wc9i53br44jqd39bk7m13b3vg2vr-texlive-xindy.bin-2018/share/texmf-dist/scripts/xindy/xindy.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/b7f2wc9i53br44jqd39bk7m13b3vg2vr-texlive-xindy.bin-2018/share/texmf-dist/scripts/xindy/texindy.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/b7f2wc9i53br44jqd39bk7m13b3vg2vr-texlive-xindy.bin-2018/bin/texindy: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/b7f2wc9i53br44jqd39bk7m13b3vg2vr-texlive-xindy.bin-2018/bin/xindy: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/b7f2wc9i53br44jqd39bk7m13b3vg2vr-texlive-xindy.bin-2018...
```
