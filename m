From: "char16t" <char16t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 1.9.5 -> 1.9.7
Date: Sun, 16 Jul 2017 21:27:04 +0000
Message-ID: <27293.c315638497@nixpkgs.nixlore.dev>
In-Reply-To: <27293@nixpkgs.nixlore.dev>
References: <27293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27293#issuecomment-315638497
X-GitHub-Login: char16t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But 
```
[valeriy@nixos:/nix/store/kb93bb6mvs9nkiq1jw4kqglj6wnkqqkk-vagrant-1.9.7/opt/vagrant]$ ldd ./embedded/gems/gems/ffi-1.9.18/ext/ffi_c/ffi_c.so
        linux-vdso.so.1 (0x00007ffeb85ea000)
        libruby.so.2.3 => not found
        libffi.so.6 => not found
        libpthread.so.0 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libpthread.so.0 (0x00007ff924a8c000)
        librt.so.1 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/librt.so.1 (0x00007ff924884000)
        libdl.so.2 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libdl.so.2 (0x00007ff924680000)
        libcrypt.so.1 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libcrypt.so.1 (0x00007ff924443000)
        libm.so.6 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libm.so.6 (0x00007ff924130000)
        libc.so.6 => /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib/libc.so.6 (0x00007ff923d91000)
        /nix/store/kjwbqnh13dxh6w4pk2gb3ddmhpiaihqg-glibc-2.25/lib64/ld-linux-x86-64.so.2 (0x00005654d7366000)
```
