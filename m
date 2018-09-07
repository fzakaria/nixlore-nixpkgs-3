From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Androidndk standalone toolchain support
Date: Fri, 07 Sep 2018 21:42:11 +0000
Message-ID: <45757.c419573446@nixpkgs.nixlore.dev>
In-Reply-To: <45757@nixpkgs.nixlore.dev>
References: <45757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45757#issuecomment-419573446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45757&attempt_id=d13b78bd-2c89-499a-8508-243a3c754034)

Attempted: pkgsCross.aarch64-android-prebuilt.hello

Partial log (click to expand)
```
make[2]: Leaving directory '/build/hello-2.10'
make[1]: Leaving directory '/build/hello-2.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4y5a8x39fqmd10wva90r93dvzvbgzb4k-hello-2.10-aarch64-unknown-linux-android
shrinking /nix/store/4y5a8x39fqmd10wva90r93dvzvbgzb4k-hello-2.10-aarch64-unknown-linux-android/bin/hello
gzipping man pages under /nix/store/4y5a8x39fqmd10wva90r93dvzvbgzb4k-hello-2.10-aarch64-unknown-linux-android/share/man/
aarch64-unknown-linux-android-strip is /nix/store/rrdhzmwx0n9s014hscdiggsa7d641169-ndk-gcc-binutils/bin/aarch64-unknown-linux-android-strip
stripping (with command aarch64-unknown-linux-android-strip and flags -S) in /nix/store/4y5a8x39fqmd10wva90r93dvzvbgzb4k-hello-2.10-aarch64-unknown-linux-android/lib  /nix/store/4y5a8x39fqmd10wva90r93dvzvbgzb4k-hello-2.10-aarch64-unknown-linux-android/bin
patching script interpreter paths in /nix/store/4y5a8x39fqmd10wva90r93dvzvbgzb4k-hello-2.10-aarch64-unknown-linux-android
checking for references to /build in /nix/store/4y5a8x39fqmd10wva90r93dvzvbgzb4k-hello-2.10-aarch64-unknown-linux-android...
```
