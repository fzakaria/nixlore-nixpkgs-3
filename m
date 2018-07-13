From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdb: 1.3.15 -> 1.3.16
Date: Fri, 13 Jul 2018 01:55:18 +0000
Message-ID: <43452.c404702154@nixpkgs.nixlore.dev>
In-Reply-To: <43452@nixpkgs.nixlore.dev>
References: <43452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43452#issuecomment-404702154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43452&attempt_id=1bfadcf0-6c16-468c-87a7-f38091949a43)

Attempted: tdb

Partial log (click to expand)
```
shrinking /nix/store/7jq7pibf3sag484ic730dy0fwll90rfx-tdb-1.3.16/bin/tdbbackup
shrinking /nix/store/7jq7pibf3sag484ic730dy0fwll90rfx-tdb-1.3.16/bin/tdbtool
shrinking /nix/store/7jq7pibf3sag484ic730dy0fwll90rfx-tdb-1.3.16/lib/libtdb.so.1.3.16
shrinking /nix/store/7jq7pibf3sag484ic730dy0fwll90rfx-tdb-1.3.16/lib/python2.7/site-packages/tdb.so
gzipping man pages under /nix/store/7jq7pibf3sag484ic730dy0fwll90rfx-tdb-1.3.16/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7jq7pibf3sag484ic730dy0fwll90rfx-tdb-1.3.16/lib  /nix/store/7jq7pibf3sag484ic730dy0fwll90rfx-tdb-1.3.16/bin 
patching script interpreter paths in /nix/store/7jq7pibf3sag484ic730dy0fwll90rfx-tdb-1.3.16
checking for references to /tmp/nix-build-tdb-1.3.16.drv-0 in /nix/store/7jq7pibf3sag484ic730dy0fwll90rfx-tdb-1.3.16...
/nix/store/7jq7pibf3sag484ic730dy0fwll90rfx-tdb-1.3.16
```
