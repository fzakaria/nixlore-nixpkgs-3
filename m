From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjdk8 build fails
Date: Sun, 31 May 2015 15:13:09 +0000
Message-ID: <8090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8090
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
## Starting hotspot
make[2]: warning: -jN forced in submake: disabling jobserver mode.
INFO: ENABLE_FULL_DEBUG_SYMBOLS=1
INFO: ALT_OBJCOPY=/nix/store/yxg5zsjxp1l16xk7r23rayyc18fkxynk-binutils-2.23.1/bin/objcopy
INFO: /nix/store/yxg5zsjxp1l16xk7r23rayyc18fkxynk-binutils-2.23.1/bin/objcopy cmd found so will create .debuginfo files.
INFO: STRIP_POLICY=min_strip
INFO: ZIP_DEBUGINFO_FILES=1
INFO: ENABLE_FULL_DEBUG_SYMBOLS=1
INFO: ALT_OBJCOPY=/nix/store/yxg5zsjxp1l16xk7r23rayyc18fkxynk-binutils-2.23.1/bin/objcopy
INFO: /nix/store/yxg5zsjxp1l16xk7r23rayyc18fkxynk-binutils-2.23.1/bin/objcopy cmd found so will create .debuginfo files.
INFO: STRIP_POLICY=min_strip
INFO: ZIP_DEBUGINFO_FILES=1
INFO: ENABLE_FULL_DEBUG_SYMBOLS=1
INFO: ALT_OBJCOPY=/nix/store/yxg5zsjxp1l16xk7r23rayyc18fkxynk-binutils-2.23.1/bin/objcopy
INFO: /nix/store/yxg5zsjxp1l16xk7r23rayyc18fkxynk-binutils-2.23.1/bin/objcopy cmd found so will create .debuginfo files.
INFO: STRIP_POLICY=min_strip
INFO: ZIP_DEBUGINFO_FILES=1
*** This OS is not supported: Linux archachatina 4.0.4 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
make[5]: *** [check_os_version] Error 1
/tmp/nix-build-openjdk-8u40b27.drv-0/hotspot-jdk8u40-b27/make/linux/Makefile:238: recipe for target 'check_os_version' failed
/tmp/nix-build-openjdk-8u40b27.drv-0/hotspot-jdk8u40-b27/make/linux/Makefile:259: recipe for target 'linux_amd64_compiler2/debug' failed
make[4]: *** [linux_amd64_compiler2/debug] Error 2
Makefile:230: recipe for target 'generic_build2' failed
make[3]: *** [generic_build2] Error 2
Makefile:177: recipe for target 'product' failed
make[2]: *** [product] Error 2
HotspotWrapper.gmk:44: recipe for target '/tmp/nix-build-openjdk-8u40b27.drv-0/jdk8u40-jdk8u40-b27/build/linux-x86_64-normal-server-release/hotspot/_hotspot.timestamp' failed
make[1]: *** [/tmp/nix-build-openjdk-8u40b27.drv-0/jdk8u40-jdk8u40-b27/build/linux-x86_64-normal-server-release/hotspot/_hotspot.timestamp] Error 2
/tmp/nix-build-openjdk-8u40b27.drv-0/jdk8u40-jdk8u40-b27//make/Main.gmk:108: recipe for target 'hotspot-only' failed
make: *** [hotspot-only] Error 2
builder for ‘/nix/store/i7cw1vwyl0z8z5nw6r5zgngcgdcd5a7g-openjdk-8u40b27.drv’ failed with exit code 2
error: build of ‘/nix/store/i7cw1vwyl0z8z5nw6r5zgngcgdcd5a7g-openjdk-8u40b27.drv’ failed
```

[Full build log.](https://gist.github.com/gebner/5ad2dd58e59655f0a27f)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8090
