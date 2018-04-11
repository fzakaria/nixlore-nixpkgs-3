From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbson: 1.9.3 -> 1.9.4
Date: Wed, 11 Apr 2018 04:37:26 +0000
Message-ID: <38719.c380324575@nixpkgs.nixlore.dev>
In-Reply-To: <38719@nixpkgs.nixlore.dev>
References: <38719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38719#issuecomment-380324575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38719&attempt_id=c5bc25d7-fa3f-44f6-a70e-281768d65b04)

Attempted: libbson

Partial log (click to expand)
```
-- Installing: /nix/store/fa8mz6nd8lrz8kdj81061pbczd00z838-libbson-1.9.4/lib/cmake/libbson-static-1.0/libbson-static-1.0-config.cmake
-- Installing: /nix/store/fa8mz6nd8lrz8kdj81061pbczd00z838-libbson-1.9.4/lib/cmake/libbson-static-1.0/libbson-static-1.0-config-version.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fa8mz6nd8lrz8kdj81061pbczd00z838-libbson-1.9.4
shrinking /nix/store/fa8mz6nd8lrz8kdj81061pbczd00z838-libbson-1.9.4/lib/libbson-1.0.so.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fa8mz6nd8lrz8kdj81061pbczd00z838-libbson-1.9.4/lib
patching script interpreter paths in /nix/store/fa8mz6nd8lrz8kdj81061pbczd00z838-libbson-1.9.4
checking for references to /build in /nix/store/fa8mz6nd8lrz8kdj81061pbczd00z838-libbson-1.9.4...
/nix/store/fa8mz6nd8lrz8kdj81061pbczd00z838-libbson-1.9.4
```
