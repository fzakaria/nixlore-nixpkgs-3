From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: fix pulseaudio references; fix SDL expressions
Date: Tue, 06 Mar 2018 15:15:31 +0000
Message-ID: <36377.c370814225@nixpkgs.nixlore.dev>
In-Reply-To: <36377@nixpkgs.nixlore.dev>
References: <36377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36377#issuecomment-370814225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36377&attempt_id=0fc9f852-6d10-4d10-8805-2d38790a4b57)

Partial log (click to expand)
```
make[2]: *** [CMakeFiles/libtgvoip.dir/build.make:1479: CMakeFiles/libtgvoip.dir/build/tdesktop/Telegram/ThirdParty/libtgvoip/NetworkSocket.o] Error 1
[  8%] Linking C static library obj.target/liblinux_glibc_wraps.a
make[1]: *** [CMakeFiles/Makefile2:620: CMakeFiles/libtgvoip.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  8%] Built target linux_glibc_wraps
[  8%] Linking CXX static library obj.target/libcrl.a
[  8%] Built target crl
make: *** [Makefile:84: all] Error 2
builder for '/nix/store/dr64qiw2bw9r6k2a6ps1mc173x2fjsld-telegram-desktop-1.2.6.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/dr64qiw2bw9r6k2a6ps1mc173x2fjsld-telegram-desktop-1.2.6.drv' failed
```
