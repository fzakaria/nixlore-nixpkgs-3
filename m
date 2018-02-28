From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.1.0 -> 6.1.5
Date: Wed, 28 Feb 2018 20:31:40 +0000
Message-ID: <36015.c369372822@nixpkgs.nixlore.dev>
In-Reply-To: <36015@nixpkgs.nixlore.dev>
References: <36015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36015#issuecomment-369372822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36015&attempt_id=27f11a8a-162c-4676-a189-4c47414760f1)

Partial log (click to expand)
```
[4356/17378] ACTION //third_party/WebKit/Source/bindings/modules/v8:generate_bindings_modules_v8_interfaces(/build/qtwebengine-everywhere-src-5.10.1/src/toolchain:target)
[4357/17378] ACTION //third_party/WebKit/Source/bindings/modules/v8:generate_bindings_modules_v8_partial_interfaces(/build/qtwebengine-everywhere-src-5.10.1/src/toolchain:target)
[4358/17378] ACTION //third_party/WebKit/Source/bindings/modules/v8:generate_bindings_modules_v8_partial_interfaces(/build/qtwebengine-everywhere-src-5.10.1/src/toolchain:target)
[4359/17378] ACTION //third_party/WebKit/Source/bindings/modules/v8:generate_bindings_modules_v8_partial_interfaces(/build/qtwebengine-everywhere-src-5.10.1/src/toolchain:target)
[4360/17378] ACTION //third_party/WebKit/Source/bindings/modules/v8:generate_bindings_modules_v8_partial_interfaces(/build/qtwebengine-everywhere-src-5.10.1/src/toolchain:target)
[4361/17378] ACTION //third_party/WebKit/Source/bindings/modules/v8:generate_bindings_modules_v8_partial_interfaces(/build/qtwebengine-everywhere-src-5.10.1/src/toolchain:target)
[4362/17378] ACTION //third_party/WebKit/Source/bindings/modules/v8:generate_bindings_modules_v8_interfaces(/build/qtwebengine-everywhere-src-5.10.1/src/toolchain:target)
building of '/nix/store/pwq8dpxp76ka2jri87bdhn2hclq3l5q7-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/2v7b9nm7q4x66z8zqizcf7fzvb0840pc-seafile-client-6.1.5.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2v7b9nm7q4x66z8zqizcf7fzvb0840pc-seafile-client-6.1.5.drv' failed
```
