From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capnproto: 0.6.1 -> 0.7.0
Date: Sun, 21 Oct 2018 14:35:46 +0000
Message-ID: <46299.c431674108@nixpkgs.nixlore.dev>
In-Reply-To: <46299@nixpkgs.nixlore.dev>
References: <46299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46299#issuecomment-431674108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46299&attempt_id=0bcdeb78-0fa2-4413-a44a-59be39ff3e9c)

Attempted: capnproto

The following builds were skipped because they don't evaluate on x86_64-darwin: rr

Partial log (click to expand)
```
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 src/kj/std/iostream.h '/nix/store/ckh3v3sia2j9gnyvwzxy24fb65q2h8pb-capnproto-0.7.0/include/kj/std'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/mkdir -p '/nix/store/ckh3v3sia2j9gnyvwzxy24fb65q2h8pb-capnproto-0.7.0/lib/pkgconfig'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 pkgconfig/capnp.pc pkgconfig/capnp-rpc.pc pkgconfig/capnp-json.pc pkgconfig/kj.pc pkgconfig/kj-async.pc pkgconfig/kj-http.pc pkgconfig/kj-test.pc '/nix/store/ckh3v3sia2j9gnyvwzxy24fb65q2h8pb-capnproto-0.7.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-capnproto-0.7.0.drv-0/capnproto-c++-0.7.0'
make[1]: Leaving directory '/private/tmp/nix-build-capnproto-0.7.0.drv-0/capnproto-c++-0.7.0'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ckh3v3sia2j9gnyvwzxy24fb65q2h8pb-capnproto-0.7.0/lib  /nix/store/ckh3v3sia2j9gnyvwzxy24fb65q2h8pb-capnproto-0.7.0/bin
patching script interpreter paths in /nix/store/ckh3v3sia2j9gnyvwzxy24fb65q2h8pb-capnproto-0.7.0
/nix/store/ckh3v3sia2j9gnyvwzxy24fb65q2h8pb-capnproto-0.7.0
```
