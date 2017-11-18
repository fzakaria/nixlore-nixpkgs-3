From: "mikoim" <mikoim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox broken due to hardcoded /usr/share/X11
Date: Sat, 18 Nov 2017 18:20:02 +0000
Message-ID: <16744.c345460660@nixpkgs.nixlore.dev>
In-Reply-To: <16744@nixpkgs.nixlore.dev>
References: <16744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16744#issuecomment-345460660
X-GitHub-Login: mikoim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Hello! Same issue occurred again.

```
> dropbox
dropbox: locating interpreter
dropbox: logging to /tmp/dropbox-antifreeze-l0y1e1
dropbox: initializing
dropbox: running python 2.7.11
dropbox: setting program path '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/dropbox'
dropbox: setting home path '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44'
dropbox: setting python path '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44:/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/python-packages-27.zip'
dropbox: python initialized
dropbox: running dropbox
dropbox: setting args
dropbox: applying overrides
dropbox: running main script
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/cryptography.hazmat.bindings._constant_time.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/cryptography.hazmat.bindings._openssl.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/cryptography.hazmat.bindings._padding.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/psutil._psutil_linux.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/psutil._psutil_posix.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/linuxffi.pthread._linuxffi_pthread.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/tornado.speedups.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/cpuid.compiled._cpuid.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/linuxffi.resolv.compiled._linuxffi_resolv.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/posixffi.libc._posixffi_libc.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/librsyncffi.compiled._librsyncffi.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/linuxffi.sys.compiled._linuxffi_sys.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/PyQt5.QtWebKit.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/PyQt5.QtCore.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/PyQt5.QtNetwork.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/PyQt5.QtGui.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/PyQt5.QtWebKitWidgets.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/PyQt5.QtWidgets.so'
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/PyQt5.QtPrintSupport.so'
xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
dropbox: load fq extension '/home/foobar/.dropbox-dist/dropbox-lnx.x86_64-40.3.44/PyQt5.QtDBus.so'
```
