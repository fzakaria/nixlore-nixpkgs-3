From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtest: Add pkgconfig support
Date: Sun, 28 Oct 2018 10:19:03 +0000
Message-ID: <49310.c433692321@nixpkgs.nixlore.dev>
In-Reply-To: <49310@nixpkgs.nixlore.dev>
References: <49310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49310#issuecomment-433692321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49310&attempt_id=57194e33-ff97-418a-a087-bfe689ab8932)

Attempted: gtest

Partial log (click to expand)
```
-- Installing: /nix/store/q2q3kq71ggd8w10rhca1qhab08gjj7m5-gtest-1.8.1/lib/libgtest_main.a
-- Installing: /nix/store/q2q3kq71ggd8w10rhca1qhab08gjj7m5-gtest-1.8.1/lib/pkgconfig/gtest.pc
-- Installing: /nix/store/q2q3kq71ggd8w10rhca1qhab08gjj7m5-gtest-1.8.1/lib/pkgconfig/gtest_main.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q2q3kq71ggd8w10rhca1qhab08gjj7m5-gtest-1.8.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q2q3kq71ggd8w10rhca1qhab08gjj7m5-gtest-1.8.1/lib
patching script interpreter paths in /nix/store/q2q3kq71ggd8w10rhca1qhab08gjj7m5-gtest-1.8.1
checking for references to /build in /nix/store/q2q3kq71ggd8w10rhca1qhab08gjj7m5-gtest-1.8.1...
/nix/store/q2q3kq71ggd8w10rhca1qhab08gjj7m5-gtest-1.8.1
```
