From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipmiview: 2.11.0 -> 2.12.0
Date: Sun, 26 Nov 2017 14:16:00 +0000
Message-ID: <26337.c347011501@nixpkgs.nixlore.dev>
In-Reply-To: <26337@nixpkgs.nixlore.dev>
References: <26337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26337#issuecomment-347011501
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 41740ec0395059d426a4b3676c45cd886d2249ad thanks

```
$ ldd /nix/store/bb7q2g6bvmvw1bj60cd2nq6yysbzh87f-IPMIView-2.13.0/libiKVM64.so
        linux-vdso.so.1 (0x00007ffd267e1000)
        libstdc++.so.6 => /nix/store/ni3s4gas1c95aqkkr67pla6k66chkmb8-gcc-6.4.0-lib/lib/libstdc++.so.6 (0x00007f025b6d8000)
        libm.so.6 => /nix/store/h1a1ncbkkhapzm0509plqjlfrgxw22f3-glibc-2.25-49/lib/libm.so.6 (0x00007f025b3c5000)
        libgcc_s.so.1 => /nix/store/ni3s4gas1c95aqkkr67pla6k66chkmb8-gcc-6.4.0-lib/lib/libgcc_s.so.1 (0x00007f025b1ae000)
        libc.so.6 => /nix/store/h1a1ncbkkhapzm0509plqjlfrgxw22f3-glibc-2.25-49/lib/libc.so.6 (0x00007f025ae0f000)
        /nix/store/h1a1ncbkkhapzm0509plqjlfrgxw22f3-glibc-2.25-49/lib64/ld-linux-x86-64.so.2 (0x00007f026037f000)
```
