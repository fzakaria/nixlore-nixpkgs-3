From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pqiv: 2.10.3 -> 2.10.4
Date: Mon, 30 Apr 2018 18:53:37 +0000
Message-ID: <39739.c385494094@nixpkgs.nixlore.dev>
In-Reply-To: <39739@nixpkgs.nixlore.dev>
References: <39739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39739#issuecomment-385494094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39739&attempt_id=6fa32d35-b97b-4091-bb9c-9ac94df7de8f)

Attempted: pqiv

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zvc94v7kq1vkcinkh0ip8rly0ssw616d-pqiv-2.10.4
shrinking /nix/store/zvc94v7kq1vkcinkh0ip8rly0ssw616d-pqiv-2.10.4/bin/pqiv
gzipping man pages under /nix/store/zvc94v7kq1vkcinkh0ip8rly0ssw616d-pqiv-2.10.4/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zvc94v7kq1vkcinkh0ip8rly0ssw616d-pqiv-2.10.4/bin
patching script interpreter paths in /nix/store/zvc94v7kq1vkcinkh0ip8rly0ssw616d-pqiv-2.10.4
checking for references to /build in /nix/store/zvc94v7kq1vkcinkh0ip8rly0ssw616d-pqiv-2.10.4...
/nix/store/zvc94v7kq1vkcinkh0ip8rly0ssw616d-pqiv-2.10.4
```
