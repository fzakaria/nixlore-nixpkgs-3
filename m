From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtest: Add pkgconfig support
Date: Sun, 28 Oct 2018 10:18:46 +0000
Message-ID: <49310.c433692306@nixpkgs.nixlore.dev>
In-Reply-To: <49310@nixpkgs.nixlore.dev>
References: <49310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49310#issuecomment-433692306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49310&attempt_id=c098c94f-f7a6-40f3-8b60-daaa0d32cfe9)

Attempted: gtest

Partial log (click to expand)
```
-- Installing: /nix/store/l9an0m1fz9kzsjs3fbvjsa15zpg6fzf3-gtest-1.8.1/include/gtest/internal/gtest-type-util.h.pump
-- Installing: /nix/store/l9an0m1fz9kzsjs3fbvjsa15zpg6fzf3-gtest-1.8.1/lib/libgtest.a
-- Installing: /nix/store/l9an0m1fz9kzsjs3fbvjsa15zpg6fzf3-gtest-1.8.1/lib/libgtest_main.a
-- Installing: /nix/store/l9an0m1fz9kzsjs3fbvjsa15zpg6fzf3-gtest-1.8.1/lib/pkgconfig/gtest.pc
-- Installing: /nix/store/l9an0m1fz9kzsjs3fbvjsa15zpg6fzf3-gtest-1.8.1/lib/pkgconfig/gtest_main.pc
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9an0m1fz9kzsjs3fbvjsa15zpg6fzf3-gtest-1.8.1/lib
patching script interpreter paths in /nix/store/l9an0m1fz9kzsjs3fbvjsa15zpg6fzf3-gtest-1.8.1
/nix/store/l9an0m1fz9kzsjs3fbvjsa15zpg6fzf3-gtest-1.8.1
```
