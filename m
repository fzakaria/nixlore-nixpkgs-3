From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mercurial: 4.5.2 -> 4.5.3
Date: Mon, 23 Apr 2018 03:58:07 +0000
Message-ID: <39081.c383447648@nixpkgs.nixlore.dev>
In-Reply-To: <39081@nixpkgs.nixlore.dev>
References: <39081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39081#issuecomment-383447648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39081&attempt_id=f00554b8-842f-490b-9f0e-fd0abdbd8a3e)

Attempted: mercurial, tortoisehg

Partial log (click to expand)
```
shrinking /nix/store/4zs01mn982bkfic8jpaqzhngws5z4cqv-mercurial-4.5.3/lib/python2.7/site-packages/mercurial/zstd.so
gzipping man pages under /nix/store/4zs01mn982bkfic8jpaqzhngws5z4cqv-mercurial-4.5.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4zs01mn982bkfic8jpaqzhngws5z4cqv-mercurial-4.5.3/lib  /nix/store/4zs01mn982bkfic8jpaqzhngws5z4cqv-mercurial-4.5.3/bin
patching script interpreter paths in /nix/store/4zs01mn982bkfic8jpaqzhngws5z4cqv-mercurial-4.5.3
/nix/store/4zs01mn982bkfic8jpaqzhngws5z4cqv-mercurial-4.5.3/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
checking for references to /build in /nix/store/4zs01mn982bkfic8jpaqzhngws5z4cqv-mercurial-4.5.3...
wrapping `/nix/store/4zs01mn982bkfic8jpaqzhngws5z4cqv-mercurial-4.5.3/bin/.hg-wrapped'...
cannot build derivation '/nix/store/apv0ndx4c6f9z06mh8wbiw4d993p29dl-tortoisehg-4.5.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/apv0ndx4c6f9z06mh8wbiw4d993p29dl-tortoisehg-4.5.3.drv' failed
```
