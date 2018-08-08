From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhull: 2012.1 -> 2016.1
Date: Wed, 08 Aug 2018 23:23:43 +0000
Message-ID: <44773.c411585321@nixpkgs.nixlore.dev>
In-Reply-To: <44773@nixpkgs.nixlore.dev>
References: <44773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44773#issuecomment-411585321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44773&attempt_id=0242d45e-0484-451e-a03f-75c7f50caef1)

Attempted: qhull

Partial log (click to expand)
```
shrinking /nix/store/86bv8qh4a3hc7gxsj4qjb5apfxyrj8nl-qhull-2016.1/bin/qhull
shrinking /nix/store/86bv8qh4a3hc7gxsj4qjb5apfxyrj8nl-qhull-2016.1/lib/libqhull_p.so.7.2.0
shrinking /nix/store/86bv8qh4a3hc7gxsj4qjb5apfxyrj8nl-qhull-2016.1/lib/libqhull.so.7.2.0
shrinking /nix/store/86bv8qh4a3hc7gxsj4qjb5apfxyrj8nl-qhull-2016.1/lib/libqhull_r.so.7.2.0
gzipping man pages under /nix/store/86bv8qh4a3hc7gxsj4qjb5apfxyrj8nl-qhull-2016.1/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/86bv8qh4a3hc7gxsj4qjb5apfxyrj8nl-qhull-2016.1/lib  /nix/store/86bv8qh4a3hc7gxsj4qjb5apfxyrj8nl-qhull-2016.1/bin
patching script interpreter paths in /nix/store/86bv8qh4a3hc7gxsj4qjb5apfxyrj8nl-qhull-2016.1
checking for references to /build in /nix/store/86bv8qh4a3hc7gxsj4qjb5apfxyrj8nl-qhull-2016.1...
/nix/store/86bv8qh4a3hc7gxsj4qjb5apfxyrj8nl-qhull-2016.1
```
