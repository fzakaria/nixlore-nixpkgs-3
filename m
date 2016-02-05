From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install GCC on OSX
Date: Fri, 05 Feb 2016 15:31:22 +0000
Message-ID: <12836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12836
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running:
`nix-shell -p gcc` on OSX El Capitan, it fails with:

```
cat: /nix/store/cazk1ri41prggxns8mvs5nschrq3mz6p-clang-wrapper-3.7.1/nix-support/libc-ldflags-before: No such file or directory
builder for ‘/nix/store/515rp1r7bhl8m3d29nsqls4xs399bwmp-gcc-4.9.3.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/mp65d5jq9zl7wa2wd7f3aqp59dr6dcf2-gcc-wrapper-4.9.3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/mp65d5jq9zl7wa2wd7f3aqp59dr6dcf2-gcc-wrapper-4.9.3.drv’ failed
/Users/yves/.nix-profile/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12836
