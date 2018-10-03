From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.7.1 -> 4.7.2
Date: Wed, 03 Oct 2018 15:55:39 +0000
Message-ID: <47759.c426691176@nixpkgs.nixlore.dev>
In-Reply-To: <47759@nixpkgs.nixlore.dev>
References: <47759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47759#issuecomment-426691176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47759&attempt_id=e20ed5b7-758f-45ec-adf3-6b00e361159e)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/w8208aspm7v263bmlcb03y192sqxpwxz-mercurial-4.7.2/lib/python2.7/site-packages/mercurial/zstd.so
shrinking /nix/store/w8208aspm7v263bmlcb03y192sqxpwxz-mercurial-4.7.2/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/w8208aspm7v263bmlcb03y192sqxpwxz-mercurial-4.7.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w8208aspm7v263bmlcb03y192sqxpwxz-mercurial-4.7.2/lib  /nix/store/w8208aspm7v263bmlcb03y192sqxpwxz-mercurial-4.7.2/bin
patching script interpreter paths in /nix/store/w8208aspm7v263bmlcb03y192sqxpwxz-mercurial-4.7.2
/nix/store/w8208aspm7v263bmlcb03y192sqxpwxz-mercurial-4.7.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hvpq9zrxxxmwqdqmzsvff0c494wrz3gy-python-2.7.15/bin/python"
checking for references to /build in /nix/store/w8208aspm7v263bmlcb03y192sqxpwxz-mercurial-4.7.2...
wrapping `/nix/store/w8208aspm7v263bmlcb03y192sqxpwxz-mercurial-4.7.2/bin/.hg-wrapped'...
/nix/store/w8208aspm7v263bmlcb03y192sqxpwxz-mercurial-4.7.2
```
