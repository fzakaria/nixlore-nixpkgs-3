From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmock: 1.8.0 -> 1.8.1
Date: Fri, 07 Sep 2018 03:51:50 +0000
Message-ID: <46273.c419314407@nixpkgs.nixlore.dev>
In-Reply-To: <46273@nixpkgs.nixlore.dev>
References: <46273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46273#issuecomment-419314407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46273&attempt_id=4ff8a250-5cf8-481c-87b8-906a7c2ae197)

Attempted: gmock

Partial log (click to expand)
```
'../googletest/src/gtest-printers.cc' -> '/nix/store/l56vjicpklg5ggiprcffzmmjv0izaspf-gtest-1.8.1/src/gtest-printers.cc'
'../googletest/src/gtest-test-part.cc' -> '/nix/store/l56vjicpklg5ggiprcffzmmjv0izaspf-gtest-1.8.1/src/gtest-test-part.cc'
'../googletest/src/gtest-typed-test.cc' -> '/nix/store/l56vjicpklg5ggiprcffzmmjv0izaspf-gtest-1.8.1/src/gtest-typed-test.cc'
'../googletest/src/gtest.cc' -> '/nix/store/l56vjicpklg5ggiprcffzmmjv0izaspf-gtest-1.8.1/src/gtest.cc'
'../googletest/src/gtest_main.cc' -> '/nix/store/l56vjicpklg5ggiprcffzmmjv0izaspf-gtest-1.8.1/src/gtest_main.cc'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l56vjicpklg5ggiprcffzmmjv0izaspf-gtest-1.8.1/lib
patching script interpreter paths in /nix/store/l56vjicpklg5ggiprcffzmmjv0izaspf-gtest-1.8.1
/nix/store/l56vjicpklg5ggiprcffzmmjv0izaspf-gtest-1.8.1
```
