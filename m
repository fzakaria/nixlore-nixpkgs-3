From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 3.0.0 -> 4.0.0
Date: Tue, 10 Apr 2018 17:15:50 +0000
Message-ID: <38692.c380179029@nixpkgs.nixlore.dev>
In-Reply-To: <38692@nixpkgs.nixlore.dev>
References: <38692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38692#issuecomment-380179029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38692&attempt_id=d4259684-ac35-4c8e-89ef-f83386f1403f)

Attempted: weston

Partial log (click to expand)
```
               ^
/build/FreeRDP-1.2.0-beta1-android9/libfreerdp/codec/progressive.c: In function 'progressive_process_tiles':
/build/FreeRDP-1.2.0-beta1-android9/libfreerdp/codec/progressive.c:1483:6: warning: 'status' may be used uninitialized in this function [-Wmaybe-uninitialized]
   if (status < 0)
      ^
make[1]: *** [CMakeFiles/Makefile2:1072: libfreerdp/CMakeFiles/freerdp.dir/all] Error 2
make: *** [Makefile:134: all] Error 2
builder for '/nix/store/kqa1c5kbp2jw6i4d67kwlskm7bf4rba1-freerdp-1.2.0-beta1+android9.drv' failed with exit code 2
cannot build derivation '/nix/store/z0m1mv2jxccamvzx9s0dx0ygjd7cz3sk-weston-4.0.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/z0m1mv2jxccamvzx9s0dx0ygjd7cz3sk-weston-4.0.0.drv' failed
```
