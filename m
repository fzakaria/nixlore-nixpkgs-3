From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yices: 2.6.0 -> 2.6.1
Date: Sat, 03 Nov 2018 11:09:32 +0000
Message-ID: <49660.c435579473@nixpkgs.nixlore.dev>
In-Reply-To: <49660@nixpkgs.nixlore.dev>
References: <49660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49660#issuecomment-435579473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49660&attempt_id=f12368b6-f7b6-4998-8a3f-51a16becae06)

Attempted: yices

Partial log (click to expand)
```
/nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 664 build/x86_64-apple-darwin16.3.0-release/dist/include/* /nix/store/v46d0fa34ywkkasrs97jlijs2bi9qfh1-yices-2.6.1/include
/nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c build/x86_64-apple-darwin16.3.0-release/dist/bin/* /nix/store/v46d0fa34ywkkasrs97jlijs2bi9qfh1-yices-2.6.1/bin
/nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c build/x86_64-apple-darwin16.3.0-release/dist/lib/* /nix/store/v46d0fa34ywkkasrs97jlijs2bi9qfh1-yices-2.6.1/lib
(cd /nix/store/v46d0fa34ywkkasrs97jlijs2bi9qfh1-yices-2.6.1/lib && ln -s -f libyices.2.dylib libyices.dylib)
make[1]: Leaving directory '/private/tmp/nix-build-yices-2.6.1.drv-0/yices2-Yices-2.6.1'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v46d0fa34ywkkasrs97jlijs2bi9qfh1-yices-2.6.1/lib  /nix/store/v46d0fa34ywkkasrs97jlijs2bi9qfh1-yices-2.6.1/bin
patching script interpreter paths in /nix/store/v46d0fa34ywkkasrs97jlijs2bi9qfh1-yices-2.6.1
/nix/store/v46d0fa34ywkkasrs97jlijs2bi9qfh1-yices-2.6.1
```
