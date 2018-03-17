From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 4.5 -> 4.5.2
Date: Sat, 17 Mar 2018 06:16:07 +0000
Message-ID: <37219.c373897766@nixpkgs.nixlore.dev>
In-Reply-To: <37219@nixpkgs.nixlore.dev>
References: <37219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37219#issuecomment-373897766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37219&attempt_id=70a5ed51-5b2a-408b-8ccf-5bd8729c5881)

Attempted: mercurial

Partial log (click to expand)
```
shrinking /nix/store/jfpii6y3g4iaih4zi49r6crp74nm5la0-mercurial-4.5.2/lib/python2.7/site-packages/mercurial/zstd.so
shrinking /nix/store/jfpii6y3g4iaih4zi49r6crp74nm5la0-mercurial-4.5.2/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/jfpii6y3g4iaih4zi49r6crp74nm5la0-mercurial-4.5.2/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jfpii6y3g4iaih4zi49r6crp74nm5la0-mercurial-4.5.2/lib  /nix/store/jfpii6y3g4iaih4zi49r6crp74nm5la0-mercurial-4.5.2/bin
patching script interpreter paths in /nix/store/jfpii6y3g4iaih4zi49r6crp74nm5la0-mercurial-4.5.2
/nix/store/jfpii6y3g4iaih4zi49r6crp74nm5la0-mercurial-4.5.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python"
checking for references to /build in /nix/store/jfpii6y3g4iaih4zi49r6crp74nm5la0-mercurial-4.5.2...
wrapping `/nix/store/jfpii6y3g4iaih4zi49r6crp74nm5la0-mercurial-4.5.2/bin/.hg-wrapped'...
/nix/store/jfpii6y3g4iaih4zi49r6crp74nm5la0-mercurial-4.5.2
```
