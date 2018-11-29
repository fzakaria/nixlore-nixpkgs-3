From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux_latest-libre is broken
Date: Thu, 29 Nov 2018 10:41:28 +0000
Message-ID: <51219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51219
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/84546614/nixlog/1
cc @alyssais 

```
unpacking sources
unpacking source archive /nix/store/0p7aybp53k00233y02wxqqadps6xzbgx-linux-4.19.3.tar.xz
source root is linux-4.19.3
setting SOURCE_DATE_EPOCH to timestamp 1542788369 of file linux-4.19.3/virt/lib/irqbypass.c
patching sources
configuring
no configure script, doing nothing
building
/nix/store/kc8llivfvmm819nh2brfn7n4ppl2djg8-stdenv-linux/setup: line 1298: /nix/store/q3xbw68xgf8x6knx7179ll525ssf849b-tags-r15295/4.19-gnu/deblob-4.19: No such file or directory
builder for '/nix/store/h9f1jfpzcxkgmzlkipj8ljm6f5krfr36-linux-4.19.3-libre-src.drv' failed with exit code 127
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51219
