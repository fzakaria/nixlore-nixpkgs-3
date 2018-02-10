From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-wmiplus: init at 1.64
Date: Sat, 10 Feb 2018 15:42:49 +0000
Message-ID: <34250.c364663945@nixpkgs.nixlore.dev>
In-Reply-To: <34250@nixpkgs.nixlore.dev>
References: <34250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34250#issuecomment-364663945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34250&attempt_id=97d25df8-558a-420c-8211-5a6e5a086a57)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/build'
make[1]: *** [Makefile:17160: stage1-bubble] Error 2
make[1]: Leaving directory '/build/build'
make: *** [Makefile:858: all] Error 2
builder for '/nix/store/6gqfbz5jq6z5ja3p9kwgrgad5r80gx80-gcc-4.5.4.drv' failed with exit code 2
cannot build derivation '/nix/store/l24aw96c529vj3qdzkgbvrn8gvvvhwnv-gcc-wrapper-4.5.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vkjybb8q4pjqhscvlf4dlaq00km8qx76-stdenv.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6nlrfymbqd56bpikvnsxdbsynswzfhqd-wmi-1.3.14.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jb5ab613k7gxn9wbzd2fkslq4j10i1ra-sensu-check-wmiplus-1.63.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jb5ab613k7gxn9wbzd2fkslq4j10i1ra-sensu-check-wmiplus-1.63.drv' failed
```
