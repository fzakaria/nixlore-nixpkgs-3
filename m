From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltl2ba: 1.1 -> 1.2b1
Date: Thu, 15 Mar 2018 04:16:51 +0000
Message-ID: <37063.c373255677@nixpkgs.nixlore.dev>
In-Reply-To: <37063@nixpkgs.nixlore.dev>
References: <37063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37063#issuecomment-373255677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37063&attempt_id=4d22f03d-460c-402a-8709-564682ef16ce)

Attempted: ltl2ba

Partial log (click to expand)
```
gcc -O3 -ansi -DNXT -o ltl2ba parse.o lex.o main.o trans.o buchi.o set.o mem.o rewrt.o cache.o alternating.o generalized.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xgh3yfq6par9ibc5ghdcpjxw6gz2qk9w-ltl2ba-1.2b1
shrinking /nix/store/xgh3yfq6par9ibc5ghdcpjxw6gz2qk9w-ltl2ba-1.2b1/bin/ltl2ba
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xgh3yfq6par9ibc5ghdcpjxw6gz2qk9w-ltl2ba-1.2b1/bin
patching script interpreter paths in /nix/store/xgh3yfq6par9ibc5ghdcpjxw6gz2qk9w-ltl2ba-1.2b1
checking for references to /build in /nix/store/xgh3yfq6par9ibc5ghdcpjxw6gz2qk9w-ltl2ba-1.2b1...
/nix/store/xgh3yfq6par9ibc5ghdcpjxw6gz2qk9w-ltl2ba-1.2b1
```
