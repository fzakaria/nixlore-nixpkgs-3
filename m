From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam broken with radeon (foss) drivers
Date: Sun, 26 Jul 2015 21:16:31 +0000
Message-ID: <9003.c125040948@nixpkgs.nixlore.dev>
In-Reply-To: <9003@nixpkgs.nixlore.dev>
References: <9003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9003#issuecomment-125040948
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka There are no 64bit libs: :cry: 

```
jascha at sinope in ~/.local/share/Steam
$ find
.
./linux32
./linux32/steamerrorreporter
./steam.sh
./steam_install_agreement.txt
./steamdeps.txt
./ubuntu12_32
./ubuntu12_32/crashhandler.so
./ubuntu12_32/steam-runtime
./ubuntu12_32/steam-runtime/COPYING
./ubuntu12_32/steam-runtime/common-licenses
./ubuntu12_32/steam-runtime/common-licenses/GPL
./ubuntu12_32/steam-runtime/common-licenses/Artistic
./ubuntu12_32/steam-runtime/common-licenses/LGPL-2.1
./ubuntu12_32/steam-runtime/common-licenses/BSD
./ubuntu12_32/steam-runtime/common-licenses/GPL-1
./ubuntu12_32/steam-runtime/common-licenses/GFDL-1.3
./ubuntu12_32/steam-runtime/common-licenses/Apache-2.0
./ubuntu12_32/steam-runtime/common-licenses/GPL-3
./ubuntu12_32/steam-runtime/common-licenses/GFDL
./ubuntu12_32/steam-runtime/common-licenses/LGPL
./ubuntu12_32/steam-runtime/common-licenses/LGPL-3
./ubuntu12_32/steam-runtime/common-licenses/GFDL-1.2
./ubuntu12_32/steam-runtime/common-licenses/GPL-2
./ubuntu12_32/steam-runtime/common-licenses/LGPL-2
./ubuntu12_32/steam-runtime/README.txt
./ubuntu12_32/steam-runtime/i386
./ubuntu12_32/steam-runtime/i386/usr
./ubuntu12_32/steam-runtime/i386/usr/lib
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libfreetype.so.6.8.0
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libX11.so.6
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libXrandr.so.2
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libXdmcp.so.6
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libXrender.so.1
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libXdmcp.so.6.0.0
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libX11.so.6.3.0
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libXrender.so.1.3.0
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libstdc++.so.6.0.18
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libxcb.so.1
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libstdc++.so.6
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libXau.so.6.0.0
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libfreetype.so.6
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libxcb.so.1.1.0
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libXau.so.6
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libXrandr.so.2.2.0
./ubuntu12_32/steam-runtime/i386/usr/lib/gcc
./ubuntu12_32/steam-runtime/i386/usr/lib/gcc/i686-linux-gnu
./ubuntu12_32/steam-runtime/i386/usr/lib/gcc/i686-linux-gnu/4.6.3
./ubuntu12_32/steam-runtime/i386/usr/share
./ubuntu12_32/steam-runtime/i386/usr/share/doc
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libxrandr2
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libxrandr2/copyright
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libxau6
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libxau6/copyright
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libgcc1
./ubuntu12_32/steam-runtime/i386/usr/share/doc/gcc-4.6-base
./ubuntu12_32/steam-runtime/i386/usr/share/doc/gcc-4.6-base/copyright
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libxrender1
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libxrender1/copyright
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libfreetype6
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libfreetype6/copyright
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libxdmcp6
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libxdmcp6/copyright
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libxcb1
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libxcb1/copyright
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libx11-6
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libx11-6/copyright
./ubuntu12_32/steam-runtime/i386/usr/share/doc/libstdc++6
./ubuntu12_32/steam-runtime/i386/lib
./ubuntu12_32/steam-runtime/i386/lib/i386-linux-gnu
./ubuntu12_32/steam-runtime/i386/lib/i386-linux-gnu/libgcc_s.so.1
./ubuntu12_32/steam
./bootstrap.tar.xz
./logs
./logs/bootstrap_log.txt
```
