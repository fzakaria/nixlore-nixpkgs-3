From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-wmiplus: init at 1.64
Date: Sat, 27 Jan 2018 04:09:42 +0000
Message-ID: <34250.r92016253@nixpkgs.nixlore.dev>
In-Reply-To: <34250@nixpkgs.nixlore.dev>
References: <34250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34250#pullrequestreview-92016253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
make[2]: Leaving directory '/build/build'
make[1]: *** [Makefile:17160: stage1-bubble] Error 2
make[1]: Leaving directory '/build/build'
make: *** [Makefile:858: all] Error 2
builder for '/nix/store/8l3yam1kpp37blvq466pa66sryd5dm5v-gcc-4.5.4.drv' failed with exit code 2
cannot build derivation '/nix/store/9qj201w8cwacihyp4mpr8q0g5f7r72mf-gcc-wrapper-4.5.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lv10hqy7zc3qfl5gafd9kyw24m19zvaa-stdenv.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lgysn1sdis3im73r0gasnli84y1zshhi-wmi-1.3.14.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xh64imqy4z7hxnqfz5gl3knsb1h8mz32-sensu-check-wmiplus-1.63.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xh64imqy4z7hxnqfz5gl3knsb1h8mz32-sensu-check-wmiplus-1.63.drv' failed
```
