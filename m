From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: compile with libcap
Date: Sat, 09 Jun 2018 23:27:18 +0000
Message-ID: <41755.c396005961@nixpkgs.nixlore.dev>
In-Reply-To: <41755@nixpkgs.nixlore.dev>
References: <41755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41755#issuecomment-396005961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41755&attempt_id=2043bd27-ca94-450a-9c02-2ad0d113e264)

Attempted: bind

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/vgr6vsqbslvffyhdihv5sky45ni0hw3y-bind-9.12.1-P2-dnsutils/bin
patching script interpreter paths in /nix/store/vgr6vsqbslvffyhdihv5sky45ni0hw3y-bind-9.12.1-P2-dnsutils
checking for references to /build in /nix/store/vgr6vsqbslvffyhdihv5sky45ni0hw3y-bind-9.12.1-P2-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/n6mrgixb2gbs89nlj740irps91114g82-bind-9.12.1-P2-host
shrinking /nix/store/n6mrgixb2gbs89nlj740irps91114g82-bind-9.12.1-P2-host/bin/host
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n6mrgixb2gbs89nlj740irps91114g82-bind-9.12.1-P2-host/bin
patching script interpreter paths in /nix/store/n6mrgixb2gbs89nlj740irps91114g82-bind-9.12.1-P2-host
checking for references to /build in /nix/store/n6mrgixb2gbs89nlj740irps91114g82-bind-9.12.1-P2-host...
/nix/store/1parnm6pg6rzz9mzhhdd326ikx1iw1hx-bind-9.12.1-P2
```
