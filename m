From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgringotts: 1.1.2 -> 1.2.1
Date: Thu, 29 Mar 2018 22:29:24 +0000
Message-ID: <38082.c377392044@nixpkgs.nixlore.dev>
In-Reply-To: <38082@nixpkgs.nixlore.dev>
References: <38082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38082#issuecomment-377392044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38082&attempt_id=b9bd5c09-7b2e-4359-bd01-408be1f9ac07)

Attempted: libgringotts

Partial log (click to expand)
```
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 ChangeLog /nix/store/9z57bh8m3wr1fjaksavpyjr8y9xanf0l-libgringotts-1.2.1/share/doc/libgringotts-1.2.1/ChangeLog
make[2]: Leaving directory '/tmp/nix-build-libgringotts-1.2.1.drv-0/libgringotts-1.2.1'
make[1]: Leaving directory '/tmp/nix-build-libgringotts-1.2.1.drv-0/libgringotts-1.2.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9z57bh8m3wr1fjaksavpyjr8y9xanf0l-libgringotts-1.2.1
shrinking /nix/store/9z57bh8m3wr1fjaksavpyjr8y9xanf0l-libgringotts-1.2.1/lib/libgringotts.so.2.0.7
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9z57bh8m3wr1fjaksavpyjr8y9xanf0l-libgringotts-1.2.1/lib
patching script interpreter paths in /nix/store/9z57bh8m3wr1fjaksavpyjr8y9xanf0l-libgringotts-1.2.1
checking for references to /tmp/nix-build-libgringotts-1.2.1.drv-0 in /nix/store/9z57bh8m3wr1fjaksavpyjr8y9xanf0l-libgringotts-1.2.1...
```
