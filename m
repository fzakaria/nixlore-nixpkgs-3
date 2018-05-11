From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.7.1 -> 1.7.2
Date: Fri, 11 May 2018 11:04:58 +0000
Message-ID: <40333.c388333254@nixpkgs.nixlore.dev>
In-Reply-To: <40333@nixpkgs.nixlore.dev>
References: <40333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40333#issuecomment-388333254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40333&attempt_id=be3875d3-d17c-4341-811b-21e6c2934c57)

Attempted: opendht

Partial log (click to expand)
```
shrinking /nix/store/j00w2x6mfk421h6z7ma1ndvp0yy3is7g-opendht-1.7.2/lib/libopendht.so.0.0.0
shrinking /nix/store/j00w2x6mfk421h6z7ma1ndvp0yy3is7g-opendht-1.7.2/bin/dhtnode
shrinking /nix/store/j00w2x6mfk421h6z7ma1ndvp0yy3is7g-opendht-1.7.2/bin/dhtchat
shrinking /nix/store/j00w2x6mfk421h6z7ma1ndvp0yy3is7g-opendht-1.7.2/bin/dhtscanner
gzipping man pages under /nix/store/j00w2x6mfk421h6z7ma1ndvp0yy3is7g-opendht-1.7.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j00w2x6mfk421h6z7ma1ndvp0yy3is7g-opendht-1.7.2/lib  /nix/store/j00w2x6mfk421h6z7ma1ndvp0yy3is7g-opendht-1.7.2/bin
patching script interpreter paths in /nix/store/j00w2x6mfk421h6z7ma1ndvp0yy3is7g-opendht-1.7.2
checking for references to /build in /nix/store/j00w2x6mfk421h6z7ma1ndvp0yy3is7g-opendht-1.7.2...
/nix/store/j00w2x6mfk421h6z7ma1ndvp0yy3is7g-opendht-1.7.2
```
