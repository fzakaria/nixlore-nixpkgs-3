From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.psql: 09.05.0210 -> 10.01.0000
Date: Sun, 18 Mar 2018 18:39:35 +0000
Message-ID: <37325.c374030548@nixpkgs.nixlore.dev>
In-Reply-To: <37325@nixpkgs.nixlore.dev>
References: <37325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37325#issuecomment-374030548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37325&attempt_id=954a32c4-fc3d-4041-b07f-cf9f6fab8a20)

Attempted: unixODBCDrivers.psql

Partial log (click to expand)
```
make[1]: Leaving directory '/build/psqlodbc-10.01.0000'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bvl6a27bgljx6ps5sxmv8cy980hmpdqc-psqlodbc-10.01.0000
shrinking /nix/store/bvl6a27bgljx6ps5sxmv8cy980hmpdqc-psqlodbc-10.01.0000/lib/psqlodbcw.so
shrinking /nix/store/bvl6a27bgljx6ps5sxmv8cy980hmpdqc-psqlodbc-10.01.0000/lib/psqlodbca.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bvl6a27bgljx6ps5sxmv8cy980hmpdqc-psqlodbc-10.01.0000/lib
patching script interpreter paths in /nix/store/bvl6a27bgljx6ps5sxmv8cy980hmpdqc-psqlodbc-10.01.0000
checking for references to /build in /nix/store/bvl6a27bgljx6ps5sxmv8cy980hmpdqc-psqlodbc-10.01.0000...
/nix/store/bvl6a27bgljx6ps5sxmv8cy980hmpdqc-psqlodbc-10.01.0000
```
