From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Wed, 17 Oct 2018 03:25:55 +0000
Message-ID: <48602.c430476603@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-430476603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=6f7fb5f7-7458-4963-9df4-25028d6ad752)

Attempted: boost, sqlite

Partial log (click to expand)
```
/nix/store/zci0w7saxf8fnrpvjqyh1hlyp0b331gz-boost-1.67_0/lib/libboost_thread.dylib: fixing dylib
/nix/store/zci0w7saxf8fnrpvjqyh1hlyp0b331gz-boost-1.67_0/lib/libboost_timer.dylib: fixing dylib
/nix/store/zci0w7saxf8fnrpvjqyh1hlyp0b331gz-boost-1.67_0/lib/libboost_type_erasure.dylib: fixing dylib
/nix/store/zci0w7saxf8fnrpvjqyh1hlyp0b331gz-boost-1.67_0/lib/libboost_unit_test_framework.dylib: fixing dylib
/nix/store/zci0w7saxf8fnrpvjqyh1hlyp0b331gz-boost-1.67_0/lib/libboost_wave.dylib: fixing dylib
/nix/store/zci0w7saxf8fnrpvjqyh1hlyp0b331gz-boost-1.67_0/lib/libboost_wserialization.dylib: fixing dylib
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/hhkqy3v635h2n24swr8bw109vjn9iivi-boost-1.67_0-dev
/nix/store/zci0w7saxf8fnrpvjqyh1hlyp0b331gz-boost-1.67_0
/nix/store/97zmdhlal5h46p6cd4zchhc3ya9zq6za-sqlite-3.24.0-bin
```
