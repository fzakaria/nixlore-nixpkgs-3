From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Sat, 31 Mar 2018 14:43:08 +0000
Message-ID: <38028.c377697770@nixpkgs.nixlore.dev>
In-Reply-To: <38028@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#issuecomment-377697770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38028&attempt_id=ae2fca9b-2324-4d20-bbbb-3fd203eeccbf)

Attempted: python2.pkgs.poppler-qt5, python3.pkgs.poppler-qt5, python2.pkgs.python-ly, python3.pkgs.python-ly

Partial log (click to expand)
```
shrinking /nix/store/d1f3m9aimkzrs3ibs4qz8pykk508ssq8-python2.7-python-poppler-qt5-0.24.2/lib/python2.7/site-packages/popplerqt5.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d1f3m9aimkzrs3ibs4qz8pykk508ssq8-python2.7-python-poppler-qt5-0.24.2/lib
patching script interpreter paths in /nix/store/d1f3m9aimkzrs3ibs4qz8pykk508ssq8-python2.7-python-poppler-qt5-0.24.2
checking for references to /build in /nix/store/d1f3m9aimkzrs3ibs4qz8pykk508ssq8-python2.7-python-poppler-qt5-0.24.2...
postPatchMkspecs
/nix/store/d1f3m9aimkzrs3ibs4qz8pykk508ssq8-python2.7-python-poppler-qt5-0.24.2
/nix/store/f75y39phbpbqfgr08jvij1plksh8iyj4-python3.6-python-poppler-qt5-0.24.2
/nix/store/ahxlydmcs11p3nhd6z0lpvyigz5rv2z0-python2.7-python-ly-0.9.5
/nix/store/wjmjp883xc356zxf8d71iys8di657h99-python3.6-python-ly-0.9.5
```
