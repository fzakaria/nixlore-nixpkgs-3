From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 4.5 -> 4.5.2
Date: Sun, 18 Mar 2018 15:24:16 +0000
Message-ID: <37219.c374007854@nixpkgs.nixlore.dev>
In-Reply-To: <37219@nixpkgs.nixlore.dev>
References: <37219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37219#issuecomment-374007854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37219&attempt_id=16196153-cc5c-4792-a27b-19977473d6b4)

Attempted: mercurial

Partial log (click to expand)
```
shrinking /nix/store/0q6hpqbxmpzd75r2jpqryn0b0ik13hvm-mercurial-4.5.2/lib/python2.7/site-packages/mercurial/zstd.so
shrinking /nix/store/0q6hpqbxmpzd75r2jpqryn0b0ik13hvm-mercurial-4.5.2/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/0q6hpqbxmpzd75r2jpqryn0b0ik13hvm-mercurial-4.5.2/share/man/
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0q6hpqbxmpzd75r2jpqryn0b0ik13hvm-mercurial-4.5.2/lib  /nix/store/0q6hpqbxmpzd75r2jpqryn0b0ik13hvm-mercurial-4.5.2/bin
patching script interpreter paths in /nix/store/0q6hpqbxmpzd75r2jpqryn0b0ik13hvm-mercurial-4.5.2
/nix/store/0q6hpqbxmpzd75r2jpqryn0b0ik13hvm-mercurial-4.5.2/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/mm4w3fvzpxvcwbi03gs4kq94i06yp564-python-2.7.14/bin/python"
checking for references to /build in /nix/store/0q6hpqbxmpzd75r2jpqryn0b0ik13hvm-mercurial-4.5.2...
wrapping `/nix/store/0q6hpqbxmpzd75r2jpqryn0b0ik13hvm-mercurial-4.5.2/bin/.hg-wrapped'...
/nix/store/0q6hpqbxmpzd75r2jpqryn0b0ik13hvm-mercurial-4.5.2
```
