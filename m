From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discover: init at 5.15.3
Date: Thu, 22 Feb 2018 08:20:40 +0000
Message-ID: <34756.c367601367@nixpkgs.nixlore.dev>
In-Reply-To: <34756@nixpkgs.nixlore.dev>
References: <34756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34756#issuecomment-367601367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34756&attempt_id=f409b4a4-137e-45ff-a1b5-68f75bb129e9)

Partial log (click to expand)
```
[ 57%] Building CXX object libdiscover/backends/PackageKitBackend/CMakeFiles/packagekit-backend.dir/TransactionSet.cpp.o
[ 58%] Building CXX object libdiscover/backends/PackageKitBackend/CMakeFiles/packagekit-backend.dir/packagekit-backend_autogen/mocs_compilation.cpp.o
[ 59%] Linking CXX shared module packagekit-backend.so
/nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/ld: warning: libappstream.so.4, needed by /nix/store/k6sn1p0riskcxj76sp3i6ls3p7vac82w-appstream-qt-0.11.8/lib/libAppStreamQt.so.0.11.8, not found (try using -rpath or -rpath-link)
collect2: error: ld returned 1 exit status
make[2]: *** [libdiscover/backends/PackageKitBackend/CMakeFiles/packagekit-backend.dir/build.make:329: libdiscover/backends/PackageKitBackend/packagekit-backend.so] Error 1
make[1]: *** [CMakeFiles/Makefile2:592: libdiscover/backends/PackageKitBackend/CMakeFiles/packagekit-backend.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for ‘/nix/store/x6snhib4xi108ipydqai583pdga683lk-discover-5.12.2.drv’ failed with exit code 2
error: build of ‘/nix/store/x6snhib4xi108ipydqai583pdga683lk-discover-5.12.2.drv’ failed
```
