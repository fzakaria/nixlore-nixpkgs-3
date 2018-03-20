From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfixposix: 0.4.1 -> 0.4.3
Date: Tue, 20 Mar 2018 18:07:04 +0000
Message-ID: <37472.c374700068@nixpkgs.nixlore.dev>
In-Reply-To: <37472@nixpkgs.nixlore.dev>
References: <37472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37472#issuecomment-374700068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37472&attempt_id=db6333f4-3bd4-4f1a-8f56-e79c1f4c4eb6)

Attempted: libfixposix

Partial log (click to expand)
```
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 src/libfixposix.pc '/nix/store/ksrz74w4gzxb2mf8yb3f3i67i80cr93v-libfixposix-0.4.3/lib/pkgconfig'
make[1]: Leaving directory '/tmp/nix-build-libfixposix-0.4.3.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ksrz74w4gzxb2mf8yb3f3i67i80cr93v-libfixposix-0.4.3
shrinking /nix/store/ksrz74w4gzxb2mf8yb3f3i67i80cr93v-libfixposix-0.4.3/lib/libfixposix.so.3.2.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ksrz74w4gzxb2mf8yb3f3i67i80cr93v-libfixposix-0.4.3/lib
patching script interpreter paths in /nix/store/ksrz74w4gzxb2mf8yb3f3i67i80cr93v-libfixposix-0.4.3
checking for references to /tmp/nix-build-libfixposix-0.4.3.drv-0 in /nix/store/ksrz74w4gzxb2mf8yb3f3i67i80cr93v-libfixposix-0.4.3...
/nix/store/ksrz74w4gzxb2mf8yb3f3i67i80cr93v-libfixposix-0.4.3
```
