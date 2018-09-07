From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmock: 1.8.0 -> 1.8.1
Date: Fri, 07 Sep 2018 03:52:45 +0000
Message-ID: <46273.c419314530@nixpkgs.nixlore.dev>
In-Reply-To: <46273@nixpkgs.nixlore.dev>
References: <46273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46273#issuecomment-419314530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46273&attempt_id=6b4115ae-8935-47f3-a2a5-534bc3898127)

Attempted: gmock

Partial log (click to expand)
```
'../googletest/src/gtest-typed-test.cc' -> '/nix/store/0scsh6q7lpa632944chmswrwaikl8i3b-gtest-1.8.1/src/gtest-typed-test.cc'
'../googletest/src/gtest.cc' -> '/nix/store/0scsh6q7lpa632944chmswrwaikl8i3b-gtest-1.8.1/src/gtest.cc'
'../googletest/src/gtest_main.cc' -> '/nix/store/0scsh6q7lpa632944chmswrwaikl8i3b-gtest-1.8.1/src/gtest_main.cc'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0scsh6q7lpa632944chmswrwaikl8i3b-gtest-1.8.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0scsh6q7lpa632944chmswrwaikl8i3b-gtest-1.8.1/lib
patching script interpreter paths in /nix/store/0scsh6q7lpa632944chmswrwaikl8i3b-gtest-1.8.1
checking for references to /build in /nix/store/0scsh6q7lpa632944chmswrwaikl8i3b-gtest-1.8.1...
/nix/store/0scsh6q7lpa632944chmswrwaikl8i3b-gtest-1.8.1
```
