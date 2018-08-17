From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.6.2 -> 4.7
Date: Fri, 17 Aug 2018 05:21:51 +0000
Message-ID: <45186.c413760662@nixpkgs.nixlore.dev>
In-Reply-To: <45186@nixpkgs.nixlore.dev>
References: <45186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45186#issuecomment-413760662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45186&attempt_id=4249002b-34aa-4df3-bfea-d79dfde816df)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/ffdaxkfi9hilgm9qqyr6b2y0s93hqbkj-mercurial-4.7/lib/python2.7/site-packages/mercurial/zstd.so
shrinking /nix/store/ffdaxkfi9hilgm9qqyr6b2y0s93hqbkj-mercurial-4.7/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/ffdaxkfi9hilgm9qqyr6b2y0s93hqbkj-mercurial-4.7/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ffdaxkfi9hilgm9qqyr6b2y0s93hqbkj-mercurial-4.7/lib  /nix/store/ffdaxkfi9hilgm9qqyr6b2y0s93hqbkj-mercurial-4.7/bin
patching script interpreter paths in /nix/store/ffdaxkfi9hilgm9qqyr6b2y0s93hqbkj-mercurial-4.7
/nix/store/ffdaxkfi9hilgm9qqyr6b2y0s93hqbkj-mercurial-4.7/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/9gfk6klv3zajmibdsvn4yhz20z6vg5gw-python-2.7.15/bin/python"
checking for references to /build in /nix/store/ffdaxkfi9hilgm9qqyr6b2y0s93hqbkj-mercurial-4.7...
wrapping `/nix/store/ffdaxkfi9hilgm9qqyr6b2y0s93hqbkj-mercurial-4.7/bin/.hg-wrapped'...
/nix/store/ffdaxkfi9hilgm9qqyr6b2y0s93hqbkj-mercurial-4.7
```
