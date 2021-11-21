From: "quinn-dougherty" <quinn-dougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox-cli refuses to sync
Date: Sun, 21 Nov 2021 16:24:12 +0000
Message-ID: <35303.c974848755@nixpkgs.nixlore.dev>
In-Reply-To: <35303@nixpkgs.nixlore.dev>
References: <35303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35303#issuecomment-974848755
X-GitHub-Login: quinn-dougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone else get stuck here when they try to run Dropbox cli? I'm on nixos 21.11pre. 

```
dropbox: load fq extension '/home/qd/.dropbox-dist/dropbox-lnx.x86_64-135.4.4221/cryptography.hazmat.bindings._openssl.cpython-38-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/qd/.dropbox-dist/dropbox-lnx.x86_64-135.4.4221/cryptography.hazmat.bindings._padding.cpython-38-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/qd/.dropbox-dist/dropbox-lnx.x86_64-135.4.4221/psutil._psutil_linux.cpython-38-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/qd/.dropbox-dist/dropbox-lnx.x86_64-135.4.4221/psutil._psutil_posix.cpython-38-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/qd/.dropbox-dist/dropbox-lnx.x86_64-135.4.4221/apex._apex.cpython-38-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/qd/.dropbox-dist/dropbox-lnx.x86_64-135.4.4221/tornado.speedups.cpython-38-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/qd/.dropbox-dist/dropbox-lnx.x86_64-135.4.4221/wrapt._wrappers.cpython-38-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/qd/.dropbox-dist/dropbox-lnx.x86_64-135.4.4221/PyQt5.QtCore.cpython-38-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/qd/.dropbox-dist/dropbox-lnx.x86_64-135.4.4221/PyQt5.QtGui.cpython-38-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/qd/.dropbox-dist/dropbox-lnx.x86_64-135.4.4221/PyQt5.QtWidgets.cpython-38-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/qd/.dropbox-dist/dropbox-lnx.x86_64-135.4.4221/PyQt5.QtDBus.cpython-38-x86_64-linux-gnu.so'
```
