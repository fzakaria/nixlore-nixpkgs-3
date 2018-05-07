From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.4.15 -> 1.5
Date: Mon, 07 May 2018 08:39:46 +0000
Message-ID: <40084.c386998724@nixpkgs.nixlore.dev>
In-Reply-To: <40084@nixpkgs.nixlore.dev>
References: <40084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40084#issuecomment-386998724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40084&attempt_id=e6f032c5-bc96-4723-a122-055185f06014)

Attempted: mosquitto

Partial log (click to expand)
```
[ 93%] Building C object src/CMakeFiles/mosquitto.dir/websockets.c.o
[ 94%] Building C object src/CMakeFiles/mosquitto.dir/__/lib/will_mosq.c.o
[ 95%] Building C object src/CMakeFiles/mosquitto.dir/bridge.c.o
[ 96%] Linking C executable mosquitto_pub
[ 96%] Built target mosquitto_pub
[ 97%] Linking C executable mosquitto
[ 97%] Built target mosquitto
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/ii4z8qgh1zsfa61gx5fr1gxidjml2vpl-mosquitto-1.5.drv' failed with exit code 2
error: build of '/nix/store/ii4z8qgh1zsfa61gx5fr1gxidjml2vpl-mosquitto-1.5.drv' failed
```
