From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: unstable-2019-07-28 -> 0.5.0
Date: Wed, 16 Oct 2019 12:01:04 +0000
Message-ID: <70971.c542666144@nixpkgs.nixlore.dev>
In-Reply-To: <70971@nixpkgs.nixlore.dev>
References: <70971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70971#issuecomment-542666144
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I pushed a commit that lists the content of the output folder. On darwin, it's :
```
[100%] Linking CXX executable devilutionx.app/Contents/MacOS/devilutionx
Copying OS X content devilutionx.app/Contents/Resources/AppIcon.icns
Copying OS X content devilutionx.app/Contents/Resources/CharisSILB.ttf
[100%] Built target devilutionx
installing
total 14932
drwxr-xr-x 16 nixbld1 nixbld      544 Oct 16 14:32 .
drwxr-xr-x 27 nixbld1 nixbld      918 Oct 16 14:30 ..
-rw-r--r--  1 nixbld1 nixbld        2 Jan  1  1970 .gitignore
-rw-r--r--  1 nixbld1 nixbld    35343 Oct 16 14:30 CMakeCache.txt
drwxr-xr-x 17 nixbld1 nixbld      578 Oct 16 14:33 CMakeFiles
-r--r--r--  1 nixbld1 nixbld     3870 Oct 16 14:30 CPackConfig.cmake
-r--r--r--  1 nixbld1 nixbld     4347 Oct 16 14:30 CPackSourceConfig.cmake
-rw-r--r--  1 nixbld1 nixbld   132032 Oct 16 14:30 Makefile
-rw-r--r--  1 nixbld1 nixbld     1731 Oct 16 14:30 cmake_install.cmake
-rw-r--r--  1 nixbld1 nixbld       77 Oct 16 14:30 config.h
drwxr-xr-x  3 nixbld1 nixbld      102 Oct 16 14:30 devilutionx.app
-rw-r--r--  1 nixbld1 nixbld    18512 Oct 16 14:32 libPKWare.a
-rw-r--r--  1 nixbld1 nixbld    43848 Oct 16 14:32 libRadon.a
-rw-r--r--  1 nixbld1 nixbld   103104 Oct 16 14:32 libStormLib.a
-rw-r--r--  1 nixbld1 nixbld 14875984 Oct 16 14:32 libdevilution.a
-rw-r--r--  1 nixbld1 nixbld    42976 Oct 16 14:30 libsmacker.a
```

It seems like `devilutionx.app` is the executable file. 

Do you know what we should do in this case?
