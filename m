From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-slim-10_x: 10.12.0 -> 11.0.0
Date: Sat, 27 Oct 2018 05:05:55 +0000
Message-ID: <49207.c433591500@nixpkgs.nixlore.dev>
In-Reply-To: <49207@nixpkgs.nixlore.dev>
References: <49207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49207#issuecomment-433591500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49207&attempt_id=c661ebb5-0b47-4193-836e-6c76111c77f2)

Attempted: nodejs-slim-10_x

Partial log (click to expand)
```
     return instance_type >= first_instance_type &&             \
../deps/v8/src/objects.h:1057:3: note: in expansion of macro 'INSTANCE_TYPE_CHECKER_RANGE'
   V(String, FIRST_TYPE, FIRST_NONSTRING_TYPE - 1)                   \
   ^
../deps/v8/src/objects-inl.h:98:1: note: in expansion of macro 'INSTANCE_TYPE_CHECKERS_RANGE'
 INSTANCE_TYPE_CHECKERS_RANGE(INSTANCE_TYPE_CHECKER_RANGE);
 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
  g++ -o /build/node-v11.0.0/out/Release/obj.target/v8_base/deps/v8/src/objects.o ../deps/v8/src/objects.cc '-DV8_GYP_BUILD' '-DV8_TYPED_ARRAY_MAX_SIZE_IN_HEAP=0' '-DV8_TARGET_ARCH_X64' '-DV8_EMBEDDER_STRING="-node.5"' '-DENABLE_DISASSEMBLER' '-DV8_PROMISE_INTERNAL_FIELD_COUNT=1' '-DV8_INTL_SUPPORT' '-DV8_CONCURRENT_MARKING' '-DDISABLE_UNTRUSTED_CODE_MITIGATIONS' '-DENABLE_HANDLE_ZAPPING' '-DICU_UTIL_DATA_IMPL=ICU_UTIL_DATA_STATIC' '-DUCONFIG_NO_SERVICE=1' '-DU_ENABLE_DYLOAD=0' '-DU_STATIC_IMPLEMENTATION=1' '-DU_HAVE_STD_STRING=1' '-DUCONFIG_NO_BREAK_ITERATION=0' -I../deps/v8 -I../. -I/build/node-v11.0.0/out/Release/obj/gen -I../deps/v8/include -I../deps/icu-small/source/i18n -I../deps/icu-small/source/common  -pthread -Wall -Wextra -Wno-unused-parameter -m64 -fno-strict-aliasing -m64 -fdata-sections -ffunction-sections -O3 -O3 -fno-omit-frame-pointer -fno-rtti -fno-exceptions -std=gnu++1y -MMD -MF /build/node-v11.0.0/out/Release/.deps//build/node-v11.0.0/out/Release/obj.target/v8_base/deps/v8/src/objects.o.d.raw   -c
building of '/nix/store/diz9n2j366ykdcni4v2z8c8ga3yliq92-nodejs-slim-11.0.0.drv' timed out after 3600 seconds
error: build of '/nix/store/diz9n2j366ykdcni4v2z8c8ga3yliq92-nodejs-slim-11.0.0.drv' failed
```
