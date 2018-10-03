From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.7.1 -> 4.7.2
Date: Wed, 03 Oct 2018 14:09:46 +0000
Message-ID: <47759.c426651712@nixpkgs.nixlore.dev>
In-Reply-To: <47759@nixpkgs.nixlore.dev>
References: <47759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47759#issuecomment-426651712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47759&attempt_id=e93b6541-64a7-4b7d-aa72-884185397223)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/n4l1l73z7nhwfhpqgsqn6rxvdx65f2v1-mercurial-4.7.2/lib/python2.7/site-packages/mercurial/zstd.so
shrinking /nix/store/n4l1l73z7nhwfhpqgsqn6rxvdx65f2v1-mercurial-4.7.2/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/n4l1l73z7nhwfhpqgsqn6rxvdx65f2v1-mercurial-4.7.2/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n4l1l73z7nhwfhpqgsqn6rxvdx65f2v1-mercurial-4.7.2/lib  /nix/store/n4l1l73z7nhwfhpqgsqn6rxvdx65f2v1-mercurial-4.7.2/bin
patching script interpreter paths in /nix/store/n4l1l73z7nhwfhpqgsqn6rxvdx65f2v1-mercurial-4.7.2
/nix/store/n4l1l73z7nhwfhpqgsqn6rxvdx65f2v1-mercurial-4.7.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hwvbbmqyshry7q5r6qb612i12z8pgva9-python-2.7.15/bin/python"
checking for references to /build in /nix/store/n4l1l73z7nhwfhpqgsqn6rxvdx65f2v1-mercurial-4.7.2...
wrapping `/nix/store/n4l1l73z7nhwfhpqgsqn6rxvdx65f2v1-mercurial-4.7.2/bin/.hg-wrapped'...
/nix/store/n4l1l73z7nhwfhpqgsqn6rxvdx65f2v1-mercurial-4.7.2
```
