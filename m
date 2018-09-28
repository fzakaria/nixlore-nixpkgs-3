From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: update to 69.0.3497.100 (and others), ran update.sh
Date: Fri, 28 Sep 2018 20:36:31 +0000
Message-ID: <47492.c425558587@nixpkgs.nixlore.dev>
In-Reply-To: <47492@nixpkgs.nixlore.dev>
References: <47492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47492#issuecomment-425558587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47492&attempt_id=6002c82d-a95f-461b-9f5b-904b96fba8c9)

Attempted: chromium

The following builds were skipped because they don't evaluate on x86_64-linux: google-chrome

Partial log (click to expand)
```
[867/1251] CXX obj/v8/v8_base/interpreter.o
[868/1251] CXX obj/v8/v8_base/intl.o
[869/1251] CXX obj/v8/v8_base/isolate.o
[870/1251] CXX obj/v8/v8_base/json-parser.o
[871/1251] CXX obj/v8/v8_base/json-stringifier.o
[872/1251] CXX obj/v8/v8_base/keys.o
[873/1251] CXX obj/v8/v8_base/layout-descriptor.o
building of '/nix/store/505q37n7p3gyd50r5hm7ygxwz2zmgsia-chromium-69.0.3497.100.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/zkyksmzgpl7c4gryr5wlcy2pawbw5amg-chromium-69.0.3497.100.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zkyksmzgpl7c4gryr5wlcy2pawbw5amg-chromium-69.0.3497.100.drv' failed
```
