From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capnproto: 0.6.1 -> 0.7.0
Date: Fri, 07 Sep 2018 11:27:49 +0000
Message-ID: <46299.c419410941@nixpkgs.nixlore.dev>
In-Reply-To: <46299@nixpkgs.nixlore.dev>
References: <46299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46299#issuecomment-419410941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46299&attempt_id=317832be-4c4a-4034-9e0f-966672caccd6)

Attempted: capnproto

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 src/kj/std/iostream.h '/nix/store/l8giysynpy6z07k70mrz26lva0b9gkk3-capnproto-0.7.0/include/kj/std'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/l8giysynpy6z07k70mrz26lva0b9gkk3-capnproto-0.7.0/lib/pkgconfig'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 pkgconfig/capnp.pc pkgconfig/capnp-rpc.pc pkgconfig/capnp-json.pc pkgconfig/kj.pc pkgconfig/kj-async.pc pkgconfig/kj-http.pc pkgconfig/kj-test.pc '/nix/store/l8giysynpy6z07k70mrz26lva0b9gkk3-capnproto-0.7.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-capnproto-0.7.0.drv-0/capnproto-c++-0.7.0'
make[1]: Leaving directory '/private/tmp/nix-build-capnproto-0.7.0.drv-0/capnproto-c++-0.7.0'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l8giysynpy6z07k70mrz26lva0b9gkk3-capnproto-0.7.0/lib  /nix/store/l8giysynpy6z07k70mrz26lva0b9gkk3-capnproto-0.7.0/bin
patching script interpreter paths in /nix/store/l8giysynpy6z07k70mrz26lva0b9gkk3-capnproto-0.7.0
/nix/store/l8giysynpy6z07k70mrz26lva0b9gkk3-capnproto-0.7.0
```
