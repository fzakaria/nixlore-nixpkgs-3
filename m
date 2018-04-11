From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashing: init at 2018-02-15
Date: Wed, 11 Apr 2018 21:50:02 +0000
Message-ID: <38813.c380606952@nixpkgs.nixlore.dev>
In-Reply-To: <38813@nixpkgs.nixlore.dev>
References: <38813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38813#issuecomment-380606952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38813&attempt_id=454d8aba-b11c-4a92-bf28-3ebf0c11ad47)

Attempted: dashing

Partial log (click to expand)
```
shrinking /nix/store/c6hc8p15ih0n94id2k1i29xh4yxbzj85-mercurial-4.5.2/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/c6hc8p15ih0n94id2k1i29xh4yxbzj85-mercurial-4.5.2/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c6hc8p15ih0n94id2k1i29xh4yxbzj85-mercurial-4.5.2/lib  /nix/store/c6hc8p15ih0n94id2k1i29xh4yxbzj85-mercurial-4.5.2/bin
patching script interpreter paths in /nix/store/c6hc8p15ih0n94id2k1i29xh4yxbzj85-mercurial-4.5.2
/nix/store/c6hc8p15ih0n94id2k1i29xh4yxbzj85-mercurial-4.5.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/pmsj5p5hj9ylj9lnpd0n1vr37m6kl4sa-python-2.7.14/bin/python"
checking for references to /build in /nix/store/c6hc8p15ih0n94id2k1i29xh4yxbzj85-mercurial-4.5.2...
wrapping `/nix/store/c6hc8p15ih0n94id2k1i29xh4yxbzj85-mercurial-4.5.2/bin/.hg-wrapped'...
waiting for locks or build slots...
/nix/store/6vlm6v0pdjb25w55hm701vy2g213aphv-dashing-unstable-2018-02-15-bin
```
