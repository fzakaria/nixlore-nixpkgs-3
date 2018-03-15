From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgroonga: 2.0.2 -> 2.0.3
Date: Thu, 15 Mar 2018 08:10:57 +0000
Message-ID: <37078.c373294162@nixpkgs.nixlore.dev>
In-Reply-To: <37078@nixpkgs.nixlore.dev>
References: <37078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37078#issuecomment-373294162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37078&attempt_id=d85e5d91-4231-4859-812d-f768d8c30707)

Attempted: pgroonga

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pgroonga-2.0.3'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dqrb6v4lfppacrl4x3q7jhdfw344k733-pgroonga-2.0.3
shrinking /nix/store/dqrb6v4lfppacrl4x3q7jhdfw344k733-pgroonga-2.0.3/lib/pgroonga.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dqrb6v4lfppacrl4x3q7jhdfw344k733-pgroonga-2.0.3/lib  /nix/store/dqrb6v4lfppacrl4x3q7jhdfw344k733-pgroonga-2.0.3/bin
patching script interpreter paths in /nix/store/dqrb6v4lfppacrl4x3q7jhdfw344k733-pgroonga-2.0.3
checking for references to /build in /nix/store/dqrb6v4lfppacrl4x3q7jhdfw344k733-pgroonga-2.0.3...
/nix/store/dqrb6v4lfppacrl4x3q7jhdfw344k733-pgroonga-2.0.3
```
