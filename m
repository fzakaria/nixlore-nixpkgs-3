From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guacamole: init at 0.9.14
Date: Sun, 21 Oct 2018 14:19:29 +0000
Message-ID: <48140.c431672804@nixpkgs.nixlore.dev>
In-Reply-To: <48140@nixpkgs.nixlore.dev>
References: <48140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48140#issuecomment-431672804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48140&attempt_id=191af80d-7ac0-48d1-af52-045f51ab3e40)

Attempted: guacamole

Partial log (click to expand)
```
                  ^
/build/FreeRDP-1.2.0-beta1-android9/libfreerdp/codec/progressive.c: In function 'progressive_process_tiles':
/build/FreeRDP-1.2.0-beta1-android9/libfreerdp/codec/progressive.c:1483:6: warning: 'status' may be used uninitialized in this function [-Wmaybe-uninitialized]
   if (status < 0)
      ^
make[1]: *** [CMakeFiles/Makefile2:1072: libfreerdp/CMakeFiles/freerdp.dir/all] Error 2
make: *** [Makefile:134: all] Error 2
builder for '/nix/store/jdqj5d4vijb8wclf45hsnl94xwaxwv8j-freerdp-1.2.0-beta1+android9.drv' failed with exit code 2
cannot build derivation '/nix/store/7rgv82ysl9r9q4yfj7aamv42f3j5ln71-guacamole-0.9.14.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7rgv82ysl9r9q4yfj7aamv42f3j5ln71-guacamole-0.9.14.drv' failed
```
