From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencpn: 4.8.2 -> 4.8.4
Date: Mon, 30 Apr 2018 19:59:42 +0000
Message-ID: <39745.c385511276@nixpkgs.nixlore.dev>
In-Reply-To: <39745@nixpkgs.nixlore.dev>
References: <39745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39745#issuecomment-385511276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39745&attempt_id=a643c764-dcfe-43a9-9de0-34950fed91ab)

Attempted: opencpn

Partial log (click to expand)
```

   'install_name_tool' '-change' '/nix/store/12yshvbpz9hjn7khzzf0ar67kaw6g7f7-Libsystem-osx-10.11.6/lib/libSystem_internal.dylib' '@executable_path/../MacOS/libSystem_internal.dylib' '-change' '/nix/store/12yshvbpz9hjn7khzzf0ar67kaw6g7f7-Libsystem-osx-10.11.6/lib/system/libsystem_c.dylib' '@executable_path/../MacOS/libsystem_c.dylib' '-change' '/nix/store/12yshvbpz9hjn7khzzf0ar67kaw6g7f7-Libsystem-osx-10.11.6/lib/system/libsystem_kernel.dylib' '@executable_path/../MacOS/libsystem_kernel.dylib' '-change' '/usr/lib/system/libcache.dylib' '@executable_path/../MacOS/libcache.dylib' '-change' '/usr/lib/system/libcommonCrypto.dylib' '@executable_path/../MacOS/libcommonCrypto.dylib' '-change' '/usr/lib/system/libcompiler_rt.dylib' '@executable_path/../MacOS/libcompiler_rt.dylib' '-change' '/usr/lib/system/libcopyfile.dylib' '@executable_path/../MacOS/libcopyfile.dylib' '-change' '/usr/lib/system/libcorecrypto.dylib' '@executable_path/../MacOS/libcorecrypto.dylib' '-change' '/usr/lib/system/libdispatch.dylib' '@executable_path/../MacOS/libdispatch.dylib' '-change' '/usr/lib/system/libdyld.dylib' '@executable_path/../MacOS/libdyld.dylib' '-change' '/usr/lib/system/libkeymgr.dylib' '@executable_path/../MacOS/libkeymgr.dylib' '-change' '/usr/lib/system/liblaunch.dylib' '@executable_path/../MacOS/liblaunch.dylib' '-change' '/usr/lib/system/libmacho.dylib' '@executable_path/../MacOS/libmacho.dylib' '-change' '/usr/lib/system/libquarantine.dylib' '@executable_path/../MacOS/libquarantine.dylib' '-change' '/usr/lib/system/libremovefile.dylib' '@executable_path/../MacOS/libremovefile.dylib' '-change' '/usr/lib/system/libsystem_asl.dylib' '@executable_path/../MacOS/libsystem_asl.dylib' '-change' '/usr/lib/system/libsystem_blocks.dylib' '@executable_path/../MacOS/libsystem_blocks.dylib' '-change' '/usr/lib/system/libsystem_configuration.dylib' '@executable_path/../MacOS/libsystem_configuration.dylib' '-change' '/usr/lib/system/libsystem_coreservices.dylib' '@executable_path/../MacOS/libsystem_coreservices.dylib' '-change' '/usr/lib/system/libsystem_dnssd.dylib' '@executable_path/../MacOS/libsystem_dnssd.dylib' '-change' '/usr/lib/system/libsystem_info.dylib' '@executable_path/../MacOS/libsystem_info.dylib' '-change' '/usr/lib/system/libsystem_m.dylib' '@executable_path/../MacOS/libsystem_m.dylib' '-change' '/usr/lib/system/libsystem_malloc.dylib' '@executable_path/../MacOS/libsystem_malloc.dylib' '-change' '/usr/lib/system/libsystem_network.dylib' '@executable_path/../MacOS/libsystem_network.dylib' '-change' '/usr/lib/system/libsystem_networkextension.dylib' '@executable_path/../MacOS/libsystem_networkextension.dylib' '-change' '/usr/lib/system/libsystem_notify.dylib' '@executable_path/../MacOS/libsystem_notify.dylib' '-change' '/usr/lib/system/libsystem_platform.dylib' '@executable_path/../MacOS/libsystem_platform.dylib' '-change' '/usr/lib/system/libsystem_pthread.dylib' '@executable_path/../MacOS/libsystem_pthread.dylib' '-change' '/usr/lib/system/libsystem_sandbox.dylib' '@executable_path/../MacOS/libsystem_sandbox.dylib' '-change' '/usr/lib/system/libsystem_secinit.dylib' '@executable_path/../MacOS/libsystem_secinit.dylib' '-change' '/usr/lib/system/libsystem_trace.dylib' '@executable_path/../MacOS/libsystem_trace.dylib' '-change' '/usr/lib/system/libunc.dylib' '@executable_path/../MacOS/libunc.dylib' '-change' '/usr/lib/system/libunwind.dylib' '@executable_path/../MacOS/libunwind.dylib' '-change' '/usr/lib/system/libxpc.dylib' '@executable_path/../MacOS/libxpc.dylib' '-id' '@executable_path/../MacOS/libSystem.B.dylib' '/nix/store/6rpf0wbpjxwwwx9j5p1v4xp31aav6r63-opencpn-4.8.4/bin/OpenCPN.app/Contents/MacOS/libSystem.B.dylib'
Call Stack (most recent call first):
  /nix/store/4cqfids0n64bp9mrsvry4nfdl92k6lb9-cmake-3.10.2/share/cmake-3.10/Modules/BundleUtilities.cmake:953 (fixup_bundle_item)
  cmake_install.cmake:350 (fixup_bundle)


make: *** [Makefile:65: install] Error 1
builder for '/nix/store/pp17n6c1kacr20lva59iwq284s3axz63-opencpn-4.8.4.drv' failed with exit code 2
error: build of '/nix/store/pp17n6c1kacr20lva59iwq284s3axz63-opencpn-4.8.4.drv' failed
```
