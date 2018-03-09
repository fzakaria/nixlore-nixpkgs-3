From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libzdb: 3.0 -> 3.1
Date: Fri, 09 Mar 2018 07:53:24 +0000
Message-ID: <36614.c371739493@nixpkgs.nixlore.dev>
In-Reply-To: <36614@nixpkgs.nixlore.dev>
References: <36614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36614#issuecomment-371739493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36614&attempt_id=b6af6f26-99cb-41e6-9e7a-7be85a6eb17e)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libzdb-3.1/test'
make[1]: Leaving directory '/build/libzdb-3.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zpsvgnphvh4h494h5ivifrvrb5fjzj0w-libzdb-3.1
shrinking /nix/store/zpsvgnphvh4h494h5ivifrvrb5fjzj0w-libzdb-3.1/lib/libzdb.so.11.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zpsvgnphvh4h494h5ivifrvrb5fjzj0w-libzdb-3.1/lib
patching script interpreter paths in /nix/store/zpsvgnphvh4h494h5ivifrvrb5fjzj0w-libzdb-3.1
checking for references to /build in /nix/store/zpsvgnphvh4h494h5ivifrvrb5fjzj0w-libzdb-3.1...
/nix/store/zpsvgnphvh4h494h5ivifrvrb5fjzj0w-libzdb-3.1
```
