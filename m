From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.11 -> 3.3.12
Date: Fri, 13 Jul 2018 14:55:41 +0000
Message-ID: <43485.c404857878@nixpkgs.nixlore.dev>
In-Reply-To: <43485@nixpkgs.nixlore.dev>
References: <43485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43485#issuecomment-404857878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43485&attempt_id=c6f36bbe-8f86-4659-993e-3bfd7db79bf0)

Attempted: arangodb

Partial log (click to expand)
```
../../../../3rdParty/V8/v5.7.492.77/./src/globals.h:441:7: note: forward declaration of 'class v8::internal::Heap'
 class Heap;
       ^~~~
At global scope:
cc1plus: warning: unrecognized command line option '-Wno-nonportable-include-path'
cc1plus: warning: unrecognized command line option '-Wno-undefined-var-template'
cc1plus: warning: unrecognized command line option '-Wno-gnu-zero-variadic-macro-arguments'
  CXX(target) /build/source/build/3rdParty/V8/v5.7.492.77/x64.release/obj.target/v8_base/src/profiler/heap-profiler.o
building of '/nix/store/zds3v5l0hbdvkirlakqxvxlhp9gp6n14-arangodb-3.3.12.drv' timed out after 3600 seconds
error: build of '/nix/store/zds3v5l0hbdvkirlakqxvxlhp9gp6n14-arangodb-3.3.12.drv' failed
```
