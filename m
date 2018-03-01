From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hg-git: 0.8.10 -> 0.8.11
Date: Thu, 01 Mar 2018 16:00:41 +0000
Message-ID: <36144.c369638693@nixpkgs.nixlore.dev>
In-Reply-To: <36144@nixpkgs.nixlore.dev>
References: <36144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36144#issuecomment-369638693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36144&attempt_id=8a4b4a28-ea64-41c9-951e-4b31b173ebe1)

Partial log (click to expand)
```
shrinking /nix/store/kza5ijj4hszrn23jf4d0xmr07zl1jpg4-mercurial-4.5/lib/python2.7/site-packages/mercurial/zstd.so
shrinking /nix/store/kza5ijj4hszrn23jf4d0xmr07zl1jpg4-mercurial-4.5/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/kza5ijj4hszrn23jf4d0xmr07zl1jpg4-mercurial-4.5/share/man/
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kza5ijj4hszrn23jf4d0xmr07zl1jpg4-mercurial-4.5/lib  /nix/store/kza5ijj4hszrn23jf4d0xmr07zl1jpg4-mercurial-4.5/bin
patching script interpreter paths in /nix/store/kza5ijj4hszrn23jf4d0xmr07zl1jpg4-mercurial-4.5
/nix/store/kza5ijj4hszrn23jf4d0xmr07zl1jpg4-mercurial-4.5/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/q82gn26ifzvr5nnz19cymmgh8b4317s6-python-2.7.14/bin/python"
checking for references to /build in /nix/store/kza5ijj4hszrn23jf4d0xmr07zl1jpg4-mercurial-4.5...
wrapping `/nix/store/kza5ijj4hszrn23jf4d0xmr07zl1jpg4-mercurial-4.5/bin/.hg-wrapped'...
/nix/store/kza5ijj4hszrn23jf4d0xmr07zl1jpg4-mercurial-4.5
```
