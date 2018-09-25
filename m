From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gildas: 20180801_a -> 20180901_a
Date: Tue, 25 Sep 2018 13:51:02 +0000
Message-ID: <46159.c424351243@nixpkgs.nixlore.dev>
In-Reply-To: <46159@nixpkgs.nixlore.dev>
References: <46159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46159#issuecomment-424351243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46159&attempt_id=78bdf174-f3c6-42d8-9803-1189669aaba7)

Attempted: gildas

Partial log (click to expand)
```
shrinking /nix/store/i2samn6b892vdhav0jb74vwgbs23xksy-gildas-20180901_a/libexec/lib/libclassfit.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i2samn6b892vdhav0jb74vwgbs23xksy-gildas-20180901_a/libexec  /nix/store/i2samn6b892vdhav0jb74vwgbs23xksy-gildas-20180901_a/bin
patching script interpreter paths in /nix/store/i2samn6b892vdhav0jb74vwgbs23xksy-gildas-20180901_a
/nix/store/i2samn6b892vdhav0jb74vwgbs23xksy-gildas-20180901_a/libexec/bin/gag-get-interfaces.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/kdbzhdzm43r58smfx29x3233dagihxp5-perl-5.28.0/bin/perl -w"
/nix/store/i2samn6b892vdhav0jb74vwgbs23xksy-gildas-20180901_a/libexec/bin/gag-parse-messages.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/kdbzhdzm43r58smfx29x3233dagihxp5-perl-5.28.0/bin/perl -w"
/nix/store/i2samn6b892vdhav0jb74vwgbs23xksy-gildas-20180901_a/libexec/bin/gag-format-f90.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/kdbzhdzm43r58smfx29x3233dagihxp5-perl-5.28.0/bin/perl -w"
/nix/store/i2samn6b892vdhav0jb74vwgbs23xksy-gildas-20180901_a/bin/gildas-wrapper.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/i2samn6b892vdhav0jb74vwgbs23xksy-gildas-20180901_a...
/nix/store/i2samn6b892vdhav0jb74vwgbs23xksy-gildas-20180901_a
```
