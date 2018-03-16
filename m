From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivemount: 0.8.7 -> 0.8.9
Date: Fri, 16 Mar 2018 03:01:01 +0000
Message-ID: <37155.c373589068@nixpkgs.nixlore.dev>
In-Reply-To: <37155@nixpkgs.nixlore.dev>
References: <37155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37155#issuecomment-373589068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37155&attempt_id=30f2e984-99c8-4af1-addd-6f9441e89701)

Attempted: archivemount

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-archivemount-0.8.9.drv-0/archivemount-0.8.9'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sn92kb7bgpg6arj6jfgg7yv78ap2fkll-archivemount-0.8.9
shrinking /nix/store/sn92kb7bgpg6arj6jfgg7yv78ap2fkll-archivemount-0.8.9/bin/archivemount
gzipping man pages under /nix/store/sn92kb7bgpg6arj6jfgg7yv78ap2fkll-archivemount-0.8.9/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sn92kb7bgpg6arj6jfgg7yv78ap2fkll-archivemount-0.8.9/bin 
patching script interpreter paths in /nix/store/sn92kb7bgpg6arj6jfgg7yv78ap2fkll-archivemount-0.8.9
checking for references to /tmp/nix-build-archivemount-0.8.9.drv-0 in /nix/store/sn92kb7bgpg6arj6jfgg7yv78ap2fkll-archivemount-0.8.9...
/nix/store/sn92kb7bgpg6arj6jfgg7yv78ap2fkll-archivemount-0.8.9
```
