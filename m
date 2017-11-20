From: "tanzeelrana" <tanzeelrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't load .so/.DLL for: /nix/store .... GLIBC_PRIVATE not defined in file libc.so.6 with link time reference)
Date: Mon, 20 Nov 2017 05:00:37 +0000
Message-ID: <31846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31846
X-GitHub-Login: tanzeelrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Preprocessing library aeson-1.1.2.0 fails with error

<command line>: can't load .so/.DLL for: /nix/store/zpg78y1mf0di6127q6r51kgx2q8cxsvv-glibc-2.25-49/lib/libdl.so (/nix/store/zpg78y1mf0di6127q6r51kgx2q8cxsvv-glibc-2.25-49/lib/libdl.so: symbol _dl_catch_error, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference)

### Steps to reproduce
followed these steps :
https://cardanodocs.com/for-contributors/building-from-source/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31846
