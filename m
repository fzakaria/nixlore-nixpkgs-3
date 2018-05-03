From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.12.6 -> 1.12.8
Date: Thu, 03 May 2018 01:46:22 +0000
Message-ID: <39897.c386171451@nixpkgs.nixlore.dev>
In-Reply-To: <39897@nixpkgs.nixlore.dev>
References: <39897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39897#issuecomment-386171451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39897&attempt_id=265f512e-7290-4c89-9c64-b1bf765cf450)

Attempted: dbus

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/x6zwbrfm3mm9wy3vv6zk3xcsdzz8029l-dbus-1.12.8-lib/lib
patching script interpreter paths in /nix/store/x6zwbrfm3mm9wy3vv6zk3xcsdzz8029l-dbus-1.12.8-lib
checking for references to /build in /nix/store/x6zwbrfm3mm9wy3vv6zk3xcsdzz8029l-dbus-1.12.8-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/q78mahnkvdc1m7anskdfni7x930dlrny-dbus-1.12.8-doc
strip is /nix/store/mlcnqzwci6q9cw1zfsfzzdphcyjks2n5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q78mahnkvdc1m7anskdfni7x930dlrny-dbus-1.12.8-doc
checking for references to /build in /nix/store/q78mahnkvdc1m7anskdfni7x930dlrny-dbus-1.12.8-doc...
Moving /nix/store/wc1fggxhyajvi3fzbzplkdcg8v7dk5jq-dbus-1.12.8/bin/dbus-launch to /nix/store/x6zwbrfm3mm9wy3vv6zk3xcsdzz8029l-dbus-1.12.8-lib/bin/dbus-launch
rmdir: failed to remove '/nix/store/wc1fggxhyajvi3fzbzplkdcg8v7dk5jq-dbus-1.12.8/bin': Directory not empty
/nix/store/wc1fggxhyajvi3fzbzplkdcg8v7dk5jq-dbus-1.12.8
```
