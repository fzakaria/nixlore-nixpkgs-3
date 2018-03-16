From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.12.1 -> 1.12.2
Date: Fri, 16 Mar 2018 01:50:51 +0000
Message-ID: <37059.c373578328@nixpkgs.nixlore.dev>
In-Reply-To: <37059@nixpkgs.nixlore.dev>
References: <37059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37059#issuecomment-373578328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37059&attempt_id=6ff6de63-acdd-414a-b40a-d272408a44fb)

Attempted: liferea

Partial log (click to expand)
```
make[1]: *** [Makefile:16922: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-network-manager-1.10.4.drv-0/NetworkManager-1.10.4'
make: *** [Makefile:7366: all] Error 2
builder for ‘/nix/store/xwzqws842mh15wwwahgp3c8l7q8j1680-network-manager-1.10.4.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/zcvn83dvr5nmwwzkadc9lk0j4daqs855-libproxy-0.4.15.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/la734qxifh9i97p925j5sycdkrlva9v7-glib-networking-2.54.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6pi5b262i2cblnjra77gnivls2lysdp5-geoclue-2.4.7.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/fj770bvwls7qdr6mhndkdqyqxhx1hgp1-webkitgtk-2.18.6.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/x4kflpx8bm9b1k39dcn8bi4xsx17s5g3-liferea-1.12.2.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/x4kflpx8bm9b1k39dcn8bi4xsx17s5g3-liferea-1.12.2.drv’ failed
```
