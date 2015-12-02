From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "pencil" build fails
Date: Wed, 02 Dec 2015 03:06:33 +0000
Message-ID: <11397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11397
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm based on channels/nixos-15.09.

Added `pencil` to my packages list, and this is the rebuild output:

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/a67rhxf5y04sypzv70aqfnxk0dnk26zg-xulrunner-42.0.drv
  /nix/store/y6xpwij9hjdjzm5sk19mwb3sjrlq295h-pencil-2.0.13.drv
  /nix/store/2jipy2c4szmbkzr3yyd7l8icywxirs46-system-path.drv
  /nix/store/73yjz5dvmqwwdnd57nw6gaf1vbz1sd9k-dbus-conf.drv
  /nix/store/83rq6q2jchhghd5ddp64hi32j3yhrr6c-unit-dbus.service.drv
  /nix/store/mqlmdcmyk41gjs34c2ljmhsj2whqyaik-unit-polkit.service.drv
  /nix/store/h8hkh6n9mg66h9yrgh17zk1zaapxpwgr-system-units.drv
  /nix/store/snw8p445sr11m0fa2sv0pwyr7i05915f-etc.drv
  /nix/store/xj7c66m4qfsf82b5ii66hldz48xhx9kf-nixos-15.09.git.456cba8.drv
building path(s) ‘/nix/store/hf5wh3dmmqnf8c9vhh0p5r5d1mcdnnib-xulrunner-42.0’
unpacking sources
unpacking source archive /nix/store/jg58zifrm0smzhlsind83xrgly7frpwq-firefox-42.0.source.tar.xz
source root is firefox-42.0
patching sources
configuring
grep: ../mozilla-release/configure: No such file or directory
grep: ../mozilla-release/configure: No such file or directory
configure flags: --prefix=/nix/store/hf5wh3dmmqnf8c9vhh0p5r5d1mcdnnib-xulrunner-42.0 --enable-application=xulrunner --disable-javaxpcom --with-system-jpeg --with-system-zlib --with-system-bz2 --with-system-nspr --with-system-nss --with-system-libevent --with-system-libvpx --enable-system-ffi --enable-system-hunspell --enable-system-pixman --enable-system-sqlite --enable-system-cairo --enable-gstreamer --enable-startup-notification --disable-crashreporter --disable-tests --disable-necko-wifi --disable-installer --disable-updater --disable-pulseaudio --disable-gconf --disable-debug --enable-release --enable-strip --enable-optimize 
/nix/store/bv1flp1b45svqz1gnjm9r6hypyxh4zy9-stdenv/setup: line 660: ../mozilla-release/configure: No such file or directory
builder for ‘/nix/store/a67rhxf5y04sypzv70aqfnxk0dnk26zg-xulrunner-42.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/y6xpwij9hjdjzm5sk19mwb3sjrlq295h-pencil-2.0.13.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2jipy2c4szmbkzr3yyd7l8icywxirs46-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xj7c66m4qfsf82b5ii66hldz48xhx9kf-nixos-15.09.git.456cba8.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/xj7c66m4qfsf82b5ii66hldz48xhx9kf-nixos-15.09.git.456cba8.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11397
