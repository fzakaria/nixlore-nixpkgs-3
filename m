From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timescaledb: 0.9.1 -> 0.9.2
Date: Mon, 14 May 2018 02:56:09 +0000
Message-ID: <40468.c388683208@nixpkgs.nixlore.dev>
In-Reply-To: <40468@nixpkgs.nixlore.dev>
References: <40468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40468#issuecomment-388683208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40468&attempt_id=125b4bfe-c9b4-4dbc-b840-ba6c44882e94)

Attempted: timescaledb

Partial log (click to expand)
```
-- Installing: /nix/store/i1ckhsig3r10dyw9555vglwvvsxc14dk-timescaledb-0.9.2/lib/timescaledb.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i1ckhsig3r10dyw9555vglwvvsxc14dk-timescaledb-0.9.2
shrinking /nix/store/i1ckhsig3r10dyw9555vglwvvsxc14dk-timescaledb-0.9.2/lib/timescaledb.so
shrinking /nix/store/i1ckhsig3r10dyw9555vglwvvsxc14dk-timescaledb-0.9.2/lib/timescaledb-0.9.2.so
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i1ckhsig3r10dyw9555vglwvvsxc14dk-timescaledb-0.9.2/lib
patching script interpreter paths in /nix/store/i1ckhsig3r10dyw9555vglwvvsxc14dk-timescaledb-0.9.2
checking for references to /build in /nix/store/i1ckhsig3r10dyw9555vglwvvsxc14dk-timescaledb-0.9.2...
/nix/store/i1ckhsig3r10dyw9555vglwvvsxc14dk-timescaledb-0.9.2
```
