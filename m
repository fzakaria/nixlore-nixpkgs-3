From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upx: 3.94 -> 3.95
Date: Mon, 27 Aug 2018 18:07:28 +0000
Message-ID: <45678.c416315594@nixpkgs.nixlore.dev>
In-Reply-To: <45678@nixpkgs.nixlore.dev>
References: <45678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45678#issuecomment-416315594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45678&attempt_id=2c176a0d-057c-44b0-b7ee-352353816df4)

Attempted: upx

Partial log (click to expand)
```
clang++ -I/nix/store/c8g6k8dnnd08zxvp0l9ws48xjn2x2h3b-ucl-1.03/include -Wno-unused-command-line-argument -O2 -fno-strict-aliasing -fwrapv -funsigned-char -Wall -W -Wcast-align -Wcast-qual -Wmissing-declarations -Wpointer-arith -Wshadow -Wvla -Wwrite-strings -Werror -o work.o -c work.cpp
clang++ -Wno-unused-command-line-argument -O2 -fno-strict-aliasing -fwrapv -funsigned-char -Wall -W -Wcast-align -Wcast-qual -Wmissing-declarations -Wpointer-arith -Wshadow -Wvla -Wwrite-strings -Werror -o upx.out c_file.o c_init.o c_none.o c_screen.o compress.o compress_lzma.o compress_ucl.o compress_zlib.o except.o file.o filter.o filteri.o help.o lefile.o linker.o main.o mem.o msg.o p_armpe.o p_com.o p_djgpp2.o p_exe.o p_lx_elf.o p_lx_exc.o p_lx_interp.o p_lx_sh.o p_mach.o p_ps1.o p_sys.o p_tmt.o p_tos.o p_unix.o p_vmlinx.o p_vmlinz.o p_w32pe.o p_w64pep.o p_wcle.o packer.o packer_c.o packer_f.o packhead.o packmast.o pefile.o s_djgpp2.o s_object.o s_vcsa.o s_win32.o snprintf.o stdcxx.o ui.o util.o work.o -lucl -lz
true
make: Leaving directory '/private/tmp/nix-build-upx-3.95.drv-0/upx-3.95-src/src'
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/95cq24xlb9a9ng3f5f9rdvjsdwap6zxb-upx-3.95/bin
patching script interpreter paths in /nix/store/95cq24xlb9a9ng3f5f9rdvjsdwap6zxb-upx-3.95
/nix/store/95cq24xlb9a9ng3f5f9rdvjsdwap6zxb-upx-3.95
```
