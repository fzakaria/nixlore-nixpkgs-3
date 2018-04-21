From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.0.1 -> 7.0.2
Date: Sat, 21 Apr 2018 19:59:22 +0000
Message-ID: <38906.c383325727@nixpkgs.nixlore.dev>
In-Reply-To: <38906@nixpkgs.nixlore.dev>
References: <38906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38906#issuecomment-383325727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38906&attempt_id=3f88dc60-4093-459d-8dfc-1c526a86ced8)

Attempted: tribler

Partial log (click to expand)
```
[17127/17597] CXX obj/third_party/WebKit/Source/bindings/modules/v8/bindings_modules_impl/bindings_modules_impl_jumbo_5.o
[17128/17597] CXX obj/third_party/WebKit/Source/bindings/modules/v8/bindings_modules_impl/bindings_modules_impl_jumbo_15.o
[17129/17597] CXX obj/third_party/WebKit/Source/bindings/modules/v8/bindings_modules_impl/bindings_modules_impl_jumbo_6.o
[17130/17597] CXX obj/third_party/WebKit/Source/bindings/modules/v8/bindings_modules_impl/bindings_modules_impl_jumbo_8.o
[17131/17597] CXX obj/third_party/WebKit/Source/bindings/modules/generated/EventModules.o
[17132/17597] CXX obj/third_party/WebKit/Source/bindings/modules/v8/bindings_modules_impl/bindings_modules_impl_jumbo_11.o
building of '/nix/store/s5q2wiby1vbjam278rckzag7jyq7bnqg-qtwebengine-5.10.1.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/78fc0z3l39vbxx7lnh709lwsiawknwqk-python2.7-PyQt-5.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ykhyyxzf3lfpl50156w4s9j38kcfg31v-tribler-7.0.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ykhyyxzf3lfpl50156w4s9j38kcfg31v-tribler-7.0.2.drv' failed
```
