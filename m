From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 4.5 -> 4.5.2
Date: Fri, 30 Mar 2018 06:16:17 +0000
Message-ID: <37219.c377455125@nixpkgs.nixlore.dev>
In-Reply-To: <37219@nixpkgs.nixlore.dev>
References: <37219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37219#issuecomment-377455125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37219&attempt_id=c3e8dc29-103b-4cbf-9dbc-ff34c7a4528b)

Attempted: mercurial

Partial log (click to expand)
```
shrinking /nix/store/cq96359a9nnc4363djn74hzzndqh26m2-mercurial-4.5.2/lib/python2.7/site-packages/mercurial/zstd.so
shrinking /nix/store/cq96359a9nnc4363djn74hzzndqh26m2-mercurial-4.5.2/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/cq96359a9nnc4363djn74hzzndqh26m2-mercurial-4.5.2/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cq96359a9nnc4363djn74hzzndqh26m2-mercurial-4.5.2/lib  /nix/store/cq96359a9nnc4363djn74hzzndqh26m2-mercurial-4.5.2/bin
patching script interpreter paths in /nix/store/cq96359a9nnc4363djn74hzzndqh26m2-mercurial-4.5.2
/nix/store/cq96359a9nnc4363djn74hzzndqh26m2-mercurial-4.5.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/ycr22pph2f6dyvczcyh8v0x0bd7zqgjb-python-2.7.14/bin/python"
checking for references to /build in /nix/store/cq96359a9nnc4363djn74hzzndqh26m2-mercurial-4.5.2...
wrapping `/nix/store/cq96359a9nnc4363djn74hzzndqh26m2-mercurial-4.5.2/bin/.hg-wrapped'...
/nix/store/cq96359a9nnc4363djn74hzzndqh26m2-mercurial-4.5.2
```
