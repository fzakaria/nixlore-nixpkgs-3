From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.7 -> 4.7.1
Date: Fri, 07 Sep 2018 00:35:33 +0000
Message-ID: <46243.c419283943@nixpkgs.nixlore.dev>
In-Reply-To: <46243@nixpkgs.nixlore.dev>
References: <46243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46243#issuecomment-419283943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46243&attempt_id=1f2c763e-f722-4a70-8874-bcee913ca3ec)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/995s1n9rfg6g1ax8xj916yrv3gami2c0-mercurial-4.7.1/lib/python2.7/site-packages/mercurial/zstd.so
shrinking /nix/store/995s1n9rfg6g1ax8xj916yrv3gami2c0-mercurial-4.7.1/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/995s1n9rfg6g1ax8xj916yrv3gami2c0-mercurial-4.7.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/995s1n9rfg6g1ax8xj916yrv3gami2c0-mercurial-4.7.1/lib  /nix/store/995s1n9rfg6g1ax8xj916yrv3gami2c0-mercurial-4.7.1/bin
patching script interpreter paths in /nix/store/995s1n9rfg6g1ax8xj916yrv3gami2c0-mercurial-4.7.1
/nix/store/995s1n9rfg6g1ax8xj916yrv3gami2c0-mercurial-4.7.1/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python"
checking for references to /build in /nix/store/995s1n9rfg6g1ax8xj916yrv3gami2c0-mercurial-4.7.1...
wrapping `/nix/store/995s1n9rfg6g1ax8xj916yrv3gami2c0-mercurial-4.7.1/bin/.hg-wrapped'...
/nix/store/995s1n9rfg6g1ax8xj916yrv3gami2c0-mercurial-4.7.1
```
