From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcenter: init at 0.5.0
Date: Mon, 26 Nov 2018 00:40:53 +0000
Message-ID: <49267.c441488991@nixpkgs.nixlore.dev>
In-Reply-To: <49267@nixpkgs.nixlore.dev>
References: <49267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49267#issuecomment-441488991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49267&attempt_id=02d8b1f0-864d-4350-b9d9-9bb7ef3e49b0)

Attempted: pgcenter

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xnh5lkpp7m20wrakdi5abm12qyw6jxa7-pgcenter-0.5.0-bin
shrinking /nix/store/xnh5lkpp7m20wrakdi5abm12qyw6jxa7-pgcenter-0.5.0-bin/bin/pgcenter
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xnh5lkpp7m20wrakdi5abm12qyw6jxa7-pgcenter-0.5.0-bin/bin
patching script interpreter paths in /nix/store/xnh5lkpp7m20wrakdi5abm12qyw6jxa7-pgcenter-0.5.0-bin
checking for references to /build in /nix/store/xnh5lkpp7m20wrakdi5abm12qyw6jxa7-pgcenter-0.5.0-bin...
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
/nix/store/xnh5lkpp7m20wrakdi5abm12qyw6jxa7-pgcenter-0.5.0-bin
```
