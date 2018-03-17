From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otter-browser: 0.9.94 -> 0.9.96
Date: Sat, 17 Mar 2018 10:33:03 +0000
Message-ID: <37239.c373910222@nixpkgs.nixlore.dev>
In-Reply-To: <37239@nixpkgs.nixlore.dev>
References: <37239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37239#issuecomment-373910222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37239&attempt_id=3158d0f6-b33b-4b1a-9597-de14e820ce7f)

Attempted: otter-browser

Partial log (click to expand)
```
[9836/17597] CXX host/obj/base/base/file_util_linux.o
[9837/17597] CXX host/obj/base/base/process_iterator.o
[9838/17597] CXX host/obj/base/base/file_util_proxy.o
[9839/17597] CXX host/obj/base/base/memory_mapped_file_posix.o
[9840/17597] CXX host/obj/base/base/memory_mapped_file.o
[9841/17597] CXX host/obj/base/base/file_util_posix.o
[9842/17597] CXX obj/v8/v8_snapshot/snapshot.o
building of ‘/nix/store/js3izvjn8fda1x2hay21r7prdnqwyk03-qtwebengine-5.10.1.drv’ timed out after 1800 seconds
cannot build derivation ‘/nix/store/ivzm7a4r84hbl6k60p5029w2grxr8irp-otter-browser-0.9.96.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ivzm7a4r84hbl6k60p5029w2grxr8irp-otter-browser-0.9.96.drv’ failed
```
