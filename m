From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: don't set dontPatchELF
Date: Wed, 06 Mar 2019 11:02:53 +0000
Message-ID: <55566.c470065690@nixpkgs.nixlore.dev>
In-Reply-To: <55566@nixpkgs.nixlore.dev>
References: <55566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55566#issuecomment-470065690
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on NixOS.
```
$ ldd /nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121/share/zoom-us/zoom
	linux-vdso.so.1 (0x00007fff0a999000)
	libuuid.so.1 => not found
	libdl.so.2 => /nix/store/sw54ph775lw7b9g4hlfvpx6fmlvdy8qi-glibc-2.27/lib/libdl.so.2 (0x00007fc38b44f000)
	libX11.so.6 => not found
	librt.so.1 => /nix/store/sw54ph775lw7b9g4hlfvpx6fmlvdy8qi-glibc-2.27/lib/librt.so.1 (0x00007fc38b445000)
	libxcb.so.1 => not found
	libxcb-xfixes.so.0 => not found
	libxcb-shape.so.0 => not found
	libxcb-shm.so.0 => not found
	libxcb-randr.so.0 => not found
	libxcb-image.so.0 => not found
	libxcb-keysyms.so.1 => not found
	libxcb-xtest.so.0 => not found
	libXfixes.so.3 => not found
	libglib-2.0.so.0 => not found
	libdbus-1.so.3 => not found
	libQt5WebEngineWidgets.so.5 => not found
	libQt5WebEngineCore.so.5 => not found
	libQt5Quick.so.5 => not found
	libQt5PrintSupport.so.5 => not found
	libQt5Widgets.so.5 => not found
	libQt5Gui.so.5 => not found
	libQt5WebChannel.so.5 => not found
	libQt5Qml.so.5 => not found
	libQt5Network.so.5 => not found
	libQt5Script.so.5 => not found
	libQt5DBus.so.5 => not found
	libQt5Positioning.so.5 => not found
	libQt5Core.so.5 => not found
	libGL.so.1 => not found
	libpthread.so.0 => /nix/store/sw54ph775lw7b9g4hlfvpx6fmlvdy8qi-glibc-2.27/lib/libpthread.so.0 (0x00007fc38b41a000)
	libstdc++.so.6 => not found
	libm.so.6 => /nix/store/sw54ph775lw7b9g4hlfvpx6fmlvdy8qi-glibc-2.27/lib/libm.so.6 (0x00007fc38b284000)
	libc.so.6 => /nix/store/sw54ph775lw7b9g4hlfvpx6fmlvdy8qi-glibc-2.27/lib/libc.so.6 (0x00007fc38b0ce000)
	libgcc_s.so.1 => /nix/store/sw54ph775lw7b9g4hlfvpx6fmlvdy8qi-glibc-2.27/lib/libgcc_s.so.1 (0x00007fc38aeb8000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/sw54ph775lw7b9g4hlfvpx6fmlvdy8qi-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007fc38b456000)
```
