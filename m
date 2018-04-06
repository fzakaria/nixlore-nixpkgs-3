From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-gtk: 2.4.5 -> 2.4.6
Date: Fri, 06 Apr 2018 02:46:03 +0000
Message-ID: <38498.c379133438@nixpkgs.nixlore.dev>
In-Reply-To: <38498@nixpkgs.nixlore.dev>
References: <38498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38498#issuecomment-379133438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38498&attempt_id=127d4010-90d1-49f2-9cfd-b79841c77f50)

Attempted: wireshark-gtk

Partial log (click to expand)
```
[ 88%] Building C object epan/CMakeFiles/epan.dir/compress/lzxpress.c.o
3 warnings generated.
[ 88%] Building C object epan/CMakeFiles/epan.dir/asm_utils.c.o
[ 88%] Linking C shared library ../run/libwireshark.dylib
/nix/store/my7vvyzksm9yrfj3lf9f60592w5s8zz3-clang-wrapper-5.0.1/bin/clang: line 183: /nix/store/fd9mq42lnc59mjs9rxrmi4skyrmjbs11-clang-5.0.1/bin/clang: Argument list too long
make[2]: *** [epan/CMakeFiles/epan.dir/build.make:5439: run/libwireshark.10.1.6.dylib] Error 126
make[1]: *** [CMakeFiles/Makefile2:1933: epan/CMakeFiles/epan.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/wnwy9b5bg8w43lwqf1jgl7jrq9karcrk-wireshark-gtk-2.4.6.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/wnwy9b5bg8w43lwqf1jgl7jrq9karcrk-wireshark-gtk-2.4.6.drv' failed
```
