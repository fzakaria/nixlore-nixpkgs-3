From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencpn: 4.2.0 -> 4.8.2
Date: Wed, 28 Feb 2018 08:10:03 +0000
Message-ID: <35932.c369154528@nixpkgs.nixlore.dev>
In-Reply-To: <35932@nixpkgs.nixlore.dev>
References: <35932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35932#issuecomment-369154528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35932&attempt_id=ed6c7f28-5110-4a9a-b3cd-c759cd3e6f9e)

Partial log (click to expand)
```
/nix/store/rrmcp163w4v0zx5k953pizl8y2w50rjd-cmake-3.10.2/bin/cmake -P CMakeFiles/WXCURL.dir/cmake_clean_target.cmake
/nix/store/rrmcp163w4v0zx5k953pizl8y2w50rjd-cmake-3.10.2/bin/cmake -E cmake_link_script CMakeFiles/WXCURL.dir/link.txt --verbose=1
/nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/ar qc libWXCURL.a  CMakeFiles/WXCURL.dir/src/wxcurl/base.cpp.o CMakeFiles/WXCURL.dir/src/wxcurl/dav.cpp.o CMakeFiles/WXCURL.dir/src/wxcurl/davtool.cpp.o CMakeFiles/WXCURL.dir/src/wxcurl/dialog.cpp.o CMakeFiles/WXCURL.dir/src/wxcurl/ftp.cpp.o CMakeFiles/WXCURL.dir/src/wxcurl/ftpparse.cpp.o CMakeFiles/WXCURL.dir/src/wxcurl/ftptool.cpp.o CMakeFiles/WXCURL.dir/src/wxcurl/http.cpp.o CMakeFiles/WXCURL.dir/src/wxcurl/panel.cpp.o CMakeFiles/WXCURL.dir/src/wxcurl/telnet.cpp.o CMakeFiles/WXCURL.dir/src/wxcurl/thread.cpp.o CMakeFiles/WXCURL.dir/src/wxcurl/utils.cpp.o
/nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/ranlib libWXCURL.a
make[2]: Leaving directory '/build/source/build'
[ 55%] Built target WXCURL
make[1]: Leaving directory '/build/source/build'
make: *** [Makefile:155: all] Error 2
builder for '/nix/store/7rgmliicjpvj7xbkrmpncdk0g47vyryq-opencpn-4.8.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/7rgmliicjpvj7xbkrmpncdk0g47vyryq-opencpn-4.8.2.drv' failed
```
