From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium build broken on release-16.09
Date: Wed, 22 Mar 2017 19:33:41 +0000
Message-ID: <24217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24217
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A chromium
these derivations will be built:
  /nix/store/238p7agibz37j3vaj7a9kxm87r543n7q-chromium-57.0.2987.98.drv
  /nix/store/rjrhnhwi58cay847kmn6jj0jfzhzpn15-chromium-57.0.2987.98.drv
building path(s) ‘/nix/store/943yw9187b8pwa74zkfxvf3pia4yvwz8-chromium-57.0.2987.98-sandbox’, ‘/nix/store/x80j3mjmpwiw6vdi1kgbnldf81jvmipm-chromium-57.0.2987.98’
unpacking sources
unpacking source archive /nix/store/8dbgf969vz3mxzbg0gfspcfb0l3s0v3p-chromium-57.0.2987.98.tar.xz
source root is chromium-57.0.2987.98
setting SOURCE_DATE_EPOCH to timestamp 1489089935 of file chromium-57.0.2987.98/skia/ext/skia_commit_hash.h
patching sources
applying patch /nix/store/f3iyq93w1sxan7nzgrw9157pkn7j4jvl-glibc-2.24.patch
can't find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- old/third_party/WebKit/Source/wtf/allocator/PageAllocator.cpp	2016-08-03 21:02:37.000000000 +0200
|+++ new/third_party/WebKit/Source/wtf/allocator/PageAllocator.cpp	2016-08-14 10:59:51.395354850 +0200
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
builder for ‘/nix/store/238p7agibz37j3vaj7a9kxm87r543n7q-chromium-57.0.2987.98.drv’ failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24217
