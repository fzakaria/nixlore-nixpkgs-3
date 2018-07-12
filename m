From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.4.5 -> 1.5
Date: Thu, 12 Jul 2018 20:39:21 +0000
Message-ID: <43414.c404643198@nixpkgs.nixlore.dev>
In-Reply-To: <43414@nixpkgs.nixlore.dev>
References: <43414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43414#issuecomment-404643198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43414&attempt_id=86728480-9399-44cc-9660-1d4fa19f52bf)

Attempted: mosquitto

Partial log (click to expand)
```
           ^
/tmp/nix-build-mosquitto-1.5.drv-0/mosquitto-1.5/client/sub_client_output.c:52:19: error: use of undeclared identifier 'CLOCK_REALTIME'
        if(clock_gettime(CLOCK_REALTIME, &ts) != 0){
                         ^
1 warning and 1 error generated.
make[2]: *** [client/CMakeFiles/mosquitto_sub.dir/build.make:76: client/CMakeFiles/mosquitto_sub.dir/sub_client_output.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:232: client/CMakeFiles/mosquitto_sub.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/vn8i3pnf6gz8rcxvqs9vvarkg4af7ab5-mosquitto-1.5.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/vn8i3pnf6gz8rcxvqs9vvarkg4af7ab5-mosquitto-1.5.drv' failed
```
