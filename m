From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rw: init at 1.0
Date: Thu, 19 Apr 2018 13:56:29 +0000
Message-ID: <39150.c382745555@nixpkgs.nixlore.dev>
In-Reply-To: <39150@nixpkgs.nixlore.dev>
References: <39150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39150#issuecomment-382745555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39150&attempt_id=e759d262-b9b0-44c2-bd79-50c21770a869)

Attempted: rw

Partial log (click to expand)
```
cp rw.1 /nix/store/kv7lhqcpwnlccy39g58fdslpyfpk0yfj-rw-1.0/share/man/man1/rw.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kv7lhqcpwnlccy39g58fdslpyfpk0yfj-rw-1.0
shrinking /nix/store/kv7lhqcpwnlccy39g58fdslpyfpk0yfj-rw-1.0/bin/rw
gzipping man pages under /nix/store/kv7lhqcpwnlccy39g58fdslpyfpk0yfj-rw-1.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kv7lhqcpwnlccy39g58fdslpyfpk0yfj-rw-1.0/bin
patching script interpreter paths in /nix/store/kv7lhqcpwnlccy39g58fdslpyfpk0yfj-rw-1.0
checking for references to /build in /nix/store/kv7lhqcpwnlccy39g58fdslpyfpk0yfj-rw-1.0...
/nix/store/kv7lhqcpwnlccy39g58fdslpyfpk0yfj-rw-1.0
```
