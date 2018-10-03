From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.19.0.5 -> 1.19.1
Date: Wed, 03 Oct 2018 22:00:33 +0000
Message-ID: <47821.c426818420@nixpkgs.nixlore.dev>
In-Reply-To: <47821@nixpkgs.nixlore.dev>
References: <47821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47821#issuecomment-426818420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47821&attempt_id=e66e813b-9058-4a7c-a51a-4444120ef209)

Attempted: dpkg

Partial log (click to expand)
```
shrinking /nix/store/g9rai10z6jr6s317wlipz6h1nb1widf1-dpkg-1.19.1/bin/dpkg-deb
shrinking /nix/store/g9rai10z6jr6s317wlipz6h1nb1widf1-dpkg-1.19.1/bin/dpkg-query
shrinking /nix/store/g9rai10z6jr6s317wlipz6h1nb1widf1-dpkg-1.19.1/bin/dpkg-split
shrinking /nix/store/g9rai10z6jr6s317wlipz6h1nb1widf1-dpkg-1.19.1/sbin/start-stop-daemon
gzipping man pages under /nix/store/g9rai10z6jr6s317wlipz6h1nb1widf1-dpkg-1.19.1/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g9rai10z6jr6s317wlipz6h1nb1widf1-dpkg-1.19.1/lib  /nix/store/g9rai10z6jr6s317wlipz6h1nb1widf1-dpkg-1.19.1/bin  /nix/store/g9rai10z6jr6s317wlipz6h1nb1widf1-dpkg-1.19.1/sbin
patching script interpreter paths in /nix/store/g9rai10z6jr6s317wlipz6h1nb1widf1-dpkg-1.19.1
checking for references to /build in /nix/store/g9rai10z6jr6s317wlipz6h1nb1widf1-dpkg-1.19.1...
moving /nix/store/g9rai10z6jr6s317wlipz6h1nb1widf1-dpkg-1.19.1/sbin/* to /nix/store/g9rai10z6jr6s317wlipz6h1nb1widf1-dpkg-1.19.1/bin
```
