From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capnproto: 0.6.1 -> 0.7.0
Date: Sun, 21 Oct 2018 14:39:25 +0000
Message-ID: <46299.c431674387@nixpkgs.nixlore.dev>
In-Reply-To: <46299@nixpkgs.nixlore.dev>
References: <46299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46299#issuecomment-431674387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46299&attempt_id=ae3cffda-a789-4278-af66-f8a13a4a915c)

Attempted: capnproto

The following builds were skipped because they don't evaluate on aarch64-linux: rr

Partial log (click to expand)
```
shrinking /nix/store/rl7srzrc6ifq5zqsc9r7vxjhz2dmnzg3-capnproto-0.7.0/lib/libcapnp-0.7.0.so
shrinking /nix/store/rl7srzrc6ifq5zqsc9r7vxjhz2dmnzg3-capnproto-0.7.0/lib/libkj-http-0.7.0.so
shrinking /nix/store/rl7srzrc6ifq5zqsc9r7vxjhz2dmnzg3-capnproto-0.7.0/lib/libkj-async-0.7.0.so
shrinking /nix/store/rl7srzrc6ifq5zqsc9r7vxjhz2dmnzg3-capnproto-0.7.0/lib/libkj-test-0.7.0.so
shrinking /nix/store/rl7srzrc6ifq5zqsc9r7vxjhz2dmnzg3-capnproto-0.7.0/lib/libkj-0.7.0.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rl7srzrc6ifq5zqsc9r7vxjhz2dmnzg3-capnproto-0.7.0/lib  /nix/store/rl7srzrc6ifq5zqsc9r7vxjhz2dmnzg3-capnproto-0.7.0/bin
patching script interpreter paths in /nix/store/rl7srzrc6ifq5zqsc9r7vxjhz2dmnzg3-capnproto-0.7.0
checking for references to /build in /nix/store/rl7srzrc6ifq5zqsc9r7vxjhz2dmnzg3-capnproto-0.7.0...
/nix/store/rl7srzrc6ifq5zqsc9r7vxjhz2dmnzg3-capnproto-0.7.0
```
