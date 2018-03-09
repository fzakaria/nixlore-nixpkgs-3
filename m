From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: 3.12.0.1317 -> 3.13.3.1365
Date: Fri, 09 Mar 2018 05:27:58 +0000
Message-ID: <36605.c371717485@nixpkgs.nixlore.dev>
In-Reply-To: <36605@nixpkgs.nixlore.dev>
References: <36605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36605#issuecomment-371717485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36605&attempt_id=e0506cc7-3c8a-4220-94f8-5d6d55ef6fdd)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kkr5p71q7yfbkjkrdhy3bccbqfzw0yah-libdigidocpp-3.13.3.1365
shrinking /nix/store/kkr5p71q7yfbkjkrdhy3bccbqfzw0yah-libdigidocpp-3.13.3.1365/bin/digidoc-tool
shrinking /nix/store/kkr5p71q7yfbkjkrdhy3bccbqfzw0yah-libdigidocpp-3.13.3.1365/lib/libdigidocpp.so.3.13.3
gzipping man pages under /nix/store/kkr5p71q7yfbkjkrdhy3bccbqfzw0yah-libdigidocpp-3.13.3.1365/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kkr5p71q7yfbkjkrdhy3bccbqfzw0yah-libdigidocpp-3.13.3.1365/lib  /nix/store/kkr5p71q7yfbkjkrdhy3bccbqfzw0yah-libdigidocpp-3.13.3.1365/bin
patching script interpreter paths in /nix/store/kkr5p71q7yfbkjkrdhy3bccbqfzw0yah-libdigidocpp-3.13.3.1365
checking for references to /build in /nix/store/kkr5p71q7yfbkjkrdhy3bccbqfzw0yah-libdigidocpp-3.13.3.1365...
/nix/store/kkr5p71q7yfbkjkrdhy3bccbqfzw0yah-libdigidocpp-3.13.3.1365
```
