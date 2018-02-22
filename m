From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discover: init at 5.15.3
Date: Thu, 22 Feb 2018 08:21:45 +0000
Message-ID: <34756.c367601592@nixpkgs.nixlore.dev>
In-Reply-To: <34756@nixpkgs.nixlore.dev>
References: <34756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34756#issuecomment-367601592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34756&attempt_id=7ceb5329-de19-46a9-9ce3-5d1b282c7df6)

Partial log (click to expand)
```
[100%] Linking CXX executable plasma-discover
/nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/ld: warning: libappstream.so.4, needed by /nix/store/1msy05g0zyn4khmjzkfnpjk6ks29yf1s-appstream-qt-0.11.8/lib/libAppStreamQt.so.0.11.8, not found (try using -rpath or -rpath-link)
collect2: error: ld returned 1 exit status
make[2]: *** [libdiscover/backends/PackageKitBackend/CMakeFiles/packagekit-backend.dir/build.make:329: libdiscover/backends/PackageKitBackend/packagekit-backend.so] Error 1
make[1]: *** [CMakeFiles/Makefile2:592: libdiscover/backends/PackageKitBackend/CMakeFiles/packagekit-backend.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[100%] Built target plasma-discover
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/8xy5n6zaq054lgw96lxh24wf4xlqxyka-discover-5.12.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/8xy5n6zaq054lgw96lxh24wf4xlqxyka-discover-5.12.2.drv' failed
```
