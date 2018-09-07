From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.7 -> 4.7.1
Date: Fri, 07 Sep 2018 00:32:37 +0000
Message-ID: <46243.c419283512@nixpkgs.nixlore.dev>
In-Reply-To: <46243@nixpkgs.nixlore.dev>
References: <46243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46243#issuecomment-419283512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46243&attempt_id=98615b24-e9e5-4dd5-bed0-513894470272)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/96aw0c7agkm0hw2s79md91mn8j3jfmas-mercurial-4.7.1/lib/python2.7/site-packages/mercurial/zstd.so
shrinking /nix/store/96aw0c7agkm0hw2s79md91mn8j3jfmas-mercurial-4.7.1/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/96aw0c7agkm0hw2s79md91mn8j3jfmas-mercurial-4.7.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/96aw0c7agkm0hw2s79md91mn8j3jfmas-mercurial-4.7.1/lib  /nix/store/96aw0c7agkm0hw2s79md91mn8j3jfmas-mercurial-4.7.1/bin
patching script interpreter paths in /nix/store/96aw0c7agkm0hw2s79md91mn8j3jfmas-mercurial-4.7.1
/nix/store/96aw0c7agkm0hw2s79md91mn8j3jfmas-mercurial-4.7.1/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
checking for references to /build in /nix/store/96aw0c7agkm0hw2s79md91mn8j3jfmas-mercurial-4.7.1...
wrapping `/nix/store/96aw0c7agkm0hw2s79md91mn8j3jfmas-mercurial-4.7.1/bin/.hg-wrapped'...
/nix/store/96aw0c7agkm0hw2s79md91mn8j3jfmas-mercurial-4.7.1
```
