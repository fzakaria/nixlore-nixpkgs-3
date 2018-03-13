From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: Fix build
Date: Tue, 13 Mar 2018 13:15:41 +0000
Message-ID: <36806.c372661100@nixpkgs.nixlore.dev>
In-Reply-To: <36806@nixpkgs.nixlore.dev>
References: <36806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36806#issuecomment-372661100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36806&attempt_id=9f42a453-9b6d-4140-8098-48868b17e3f6)

Attempted: conan

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qpbiad446d7lv9l07mxk523wb35j7px3-conan-1.1.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qpbiad446d7lv9l07mxk523wb35j7px3-conan-1.1.1/lib  /nix/store/qpbiad446d7lv9l07mxk523wb35j7px3-conan-1.1.1/bin
patching script interpreter paths in /nix/store/qpbiad446d7lv9l07mxk523wb35j7px3-conan-1.1.1
checking for references to /build in /nix/store/qpbiad446d7lv9l07mxk523wb35j7px3-conan-1.1.1...
wrapping `/nix/store/qpbiad446d7lv9l07mxk523wb35j7px3-conan-1.1.1/bin/conan'...
wrapping `/nix/store/qpbiad446d7lv9l07mxk523wb35j7px3-conan-1.1.1/bin/conan_build_info'...
wrapping `/nix/store/qpbiad446d7lv9l07mxk523wb35j7px3-conan-1.1.1/bin/conan_server'...
/nix/store/qpbiad446d7lv9l07mxk523wb35j7px3-conan-1.1.1
```
