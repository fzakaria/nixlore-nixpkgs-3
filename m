From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: qt5.qtwebengine: Fix darwin build
Date: Fri, 11 May 2018 10:11:32 +0000
Message-ID: <40149.c388322197@nixpkgs.nixlore.dev>
In-Reply-To: <40149@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149#issuecomment-388322197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40149&attempt_id=017a28a6-2836-44b8-aa82-6118cc98792e)

Attempted: qt5.qtwebengine

Partial log (click to expand)
```
[9327/17795] CXX obj/v8/v8_builtins_generators/binary-op-assembler.o
[9328/17795] CXX obj/v8/v8_builtins_generators/keyed-store-generic.o
[9329/17795] CXX obj/v8/v8_builtins_generators/setup-interpreter-internal.o
[9330/17795] CXX obj/v8/v8_builtins_generators/interpreter-assembler.o
[9331/17795] STAMP obj/v8/v8_builtins_setup.inputdeps.stamp
[9332/17795] CXX obj/v8/v8_builtins_generators/interpreter-intrinsics-generator.o
[9333/17795] CXX obj/v8/v8_builtins_generators/interpreter-generator.o
[9334/17795] CXX obj/v8/v8_builtins_setup/setup-isolate-full.o
building of '/nix/store/nh4xmprgx0vsp080jkjr0wlahv2977vp-qtwebengine-5.10.1.drv' timed out after 1800 seconds
error: build of '/nix/store/nh4xmprgx0vsp080jkjr0wlahv2977vp-qtwebengine-5.10.1.drv' failed
```
