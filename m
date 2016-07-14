From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-6_x: 6.2.0 -> 6.2.2
Date: Thu, 14 Jul 2016 11:43:44 +0000
Message-ID: <16314.c232642280@nixpkgs.nixlore.dev>
In-Reply-To: <16314@nixpkgs.nixlore.dev>
References: <16314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16314#issuecomment-232642280
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please make sure it builds on OSX before you merge next time ?
```
nix-build-nodejs-6.2.2.drv-0/node-v6.2.2/out/Release/obj.target/node/src/fs_event_wrap.o ../src/fs_event_wrap.cc                                                         [17/1841]
In file included from ../test/cctest/util.cc:1:
../src/util.h:14:10: fatal error: 'tr1/type_traits' file not found
#include <tr1/type_traits>
         ^
In file included from ../src/debug-agent.cc:22:
In file included from ../src/debug-agent.h:27:
../src/util.h:14:10: fatal error: 'tr1/type_traits' file not found
#include <tr1/type_traits>
         ^
In file included from ../src/fs_event_wrap.cc:2:
In file included from ../src/async-wrap-inl.h:8:
In file included from ../src/base-object-inl.h:7:
In file included from ../src/env.h:7:
In file included from ../src/debug-agent.h:27:
../src/util.h:14:10: fatal error: 'tr1/type_traits' file not found
#include <tr1/type_traits>
         ^
In file included from ../src/async-wrap.cc:2:
In file included from ../src/async-wrap-inl.h:8:
In file included from ../src/base-object-inl.h:7:
In file included from ../src/env.h:7:
In file included from ../src/debug-agent.h:27:
../src/util.h:14:10: fatal error: 'tr1/type_traits' file not found
#include <tr1/type_traits>
         ^
In file included from ../src/env.cc:1:
In file included from ../src/env.h:7:
In file included from ../src/debug-agent.h:27:
../src/util.h:14:10: fatal error: 'tr1/type_traits' file not found
#include <tr1/type_traits>
         ^
1 error generated.
```
