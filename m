From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradcpp: 0.4 -> 0.5.2
Date: Fri, 09 Mar 2018 23:11:37 +0000
Message-ID: <36705.c371971795@nixpkgs.nixlore.dev>
In-Reply-To: <36705@nixpkgs.nixlore.dev>
References: <36705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36705#issuecomment-371971795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36705&attempt_id=b4b7f46f-5c7d-4ea1-9d95-de3bd0b345b9)

Partial log (click to expand)
```
install tradcpp /nix/store/5scgpgvmyqpssnacn1alyqql4miva7gv-tradcpp-0.5.2/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5scgpgvmyqpssnacn1alyqql4miva7gv-tradcpp-0.5.2
shrinking /nix/store/5scgpgvmyqpssnacn1alyqql4miva7gv-tradcpp-0.5.2/bin/tradcpp
gzipping man pages under /nix/store/5scgpgvmyqpssnacn1alyqql4miva7gv-tradcpp-0.5.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5scgpgvmyqpssnacn1alyqql4miva7gv-tradcpp-0.5.2/bin
patching script interpreter paths in /nix/store/5scgpgvmyqpssnacn1alyqql4miva7gv-tradcpp-0.5.2
checking for references to /build in /nix/store/5scgpgvmyqpssnacn1alyqql4miva7gv-tradcpp-0.5.2...
/nix/store/5scgpgvmyqpssnacn1alyqql4miva7gv-tradcpp-0.5.2
```
