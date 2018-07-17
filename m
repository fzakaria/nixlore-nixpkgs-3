From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_3: 5.3.4 -> 5.3.5
Date: Tue, 17 Jul 2018 03:15:13 +0000
Message-ID: <43643.c405446406@nixpkgs.nixlore.dev>
In-Reply-To: <43643@nixpkgs.nixlore.dev>
References: <43643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43643#issuecomment-405446406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43643&attempt_id=28563102-3e7c-4a1c-8cc1-ea66e38eec45)

Attempted: pkgsMusl.lua5_3, pkgsMusl.lua5_3_compat, lua5_3_compat

Partial log (click to expand)
```
strip is /nix/store/9xzscgjlx45myl7dc47239wg0y98kc6d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dy2jf1rnpl1li4apk43ak4fynh876cfq-lua-5.3.5/lib  /nix/store/dy2jf1rnpl1li4apk43ak4fynh876cfq-lua-5.3.5/bin
patching script interpreter paths in /nix/store/169yqdb28k8ssj6xpp8shziys3bm7v7w-lua-5.3.5
patching script interpreter paths in /nix/store/dy2jf1rnpl1li4apk43ak4fynh876cfq-lua-5.3.5
checking for references to /build in /nix/store/169yqdb28k8ssj6xpp8shziys3bm7v7w-lua-5.3.5...
checking for references to /build in /nix/store/dy2jf1rnpl1li4apk43ak4fynh876cfq-lua-5.3.5...
waiting for the big garbage collector lock...
/nix/store/dy2jf1rnpl1li4apk43ak4fynh876cfq-lua-5.3.5
/nix/store/169yqdb28k8ssj6xpp8shziys3bm7v7w-lua-5.3.5
/nix/store/k3yxjpp7vv8nq0mjlpygnjmj0lfhrpq6-lua-5.3.5
```
