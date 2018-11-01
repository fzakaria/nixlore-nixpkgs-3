From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leveldb: 1.18 -> 1.20
Date: Thu, 01 Nov 2018 13:28:57 +0000
Message-ID: <49587.c435040929@nixpkgs.nixlore.dev>
In-Reply-To: <49587@nixpkgs.nixlore.dev>
References: <49587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49587#issuecomment-435040929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49587&attempt_id=0857a75c-57ed-46e1-8c66-911110edac87)

Attempted: leveldb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3v8v6p9a53bbxjh9dlnvnawvk062fvin-leveldb-1.20
shrinking /nix/store/3v8v6p9a53bbxjh9dlnvnawvk062fvin-leveldb-1.20/bin/leveldbutil
shrinking /nix/store/3v8v6p9a53bbxjh9dlnvnawvk062fvin-leveldb-1.20/lib/libleveldb.so.1.20
shrinking /nix/store/3v8v6p9a53bbxjh9dlnvnawvk062fvin-leveldb-1.20/lib/libleveldb.so.1
shrinking /nix/store/3v8v6p9a53bbxjh9dlnvnawvk062fvin-leveldb-1.20/lib/libleveldb.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3v8v6p9a53bbxjh9dlnvnawvk062fvin-leveldb-1.20/lib  /nix/store/3v8v6p9a53bbxjh9dlnvnawvk062fvin-leveldb-1.20/bin
patching script interpreter paths in /nix/store/3v8v6p9a53bbxjh9dlnvnawvk062fvin-leveldb-1.20
checking for references to /build in /nix/store/3v8v6p9a53bbxjh9dlnvnawvk062fvin-leveldb-1.20...
/nix/store/3v8v6p9a53bbxjh9dlnvnawvk062fvin-leveldb-1.20
```
