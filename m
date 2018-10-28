From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtest: Add pkgconfig support
Date: Sun, 28 Oct 2018 10:20:39 +0000
Message-ID: <49310.c433692420@nixpkgs.nixlore.dev>
In-Reply-To: <49310@nixpkgs.nixlore.dev>
References: <49310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49310#issuecomment-433692420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49310&attempt_id=a6a11050-c658-4128-b943-b62210483360)

Attempted: gtest

Partial log (click to expand)
```
-- Installing: /nix/store/gzl4h0xq0x5rf65yd781q5ckkng4ylpg-gtest-1.8.1/lib/libgtest_main.a
-- Installing: /nix/store/gzl4h0xq0x5rf65yd781q5ckkng4ylpg-gtest-1.8.1/lib/pkgconfig/gtest.pc
-- Installing: /nix/store/gzl4h0xq0x5rf65yd781q5ckkng4ylpg-gtest-1.8.1/lib/pkgconfig/gtest_main.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gzl4h0xq0x5rf65yd781q5ckkng4ylpg-gtest-1.8.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gzl4h0xq0x5rf65yd781q5ckkng4ylpg-gtest-1.8.1/lib
patching script interpreter paths in /nix/store/gzl4h0xq0x5rf65yd781q5ckkng4ylpg-gtest-1.8.1
checking for references to /build in /nix/store/gzl4h0xq0x5rf65yd781q5ckkng4ylpg-gtest-1.8.1...
/nix/store/gzl4h0xq0x5rf65yd781q5ckkng4ylpg-gtest-1.8.1
```
