From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtox: 1.13.0 -> 1.15.0
Date: Mon, 23 Apr 2018 16:45:06 +0000
Message-ID: <39375.c383643234@nixpkgs.nixlore.dev>
In-Reply-To: <39375@nixpkgs.nixlore.dev>
References: <39375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39375#issuecomment-383643234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39375&attempt_id=76c1e7bd-7fc2-4b3c-9b8d-f5ba5910ac37)

Attempted: qtox

Partial log (click to expand)
```
make[2]: *** [CMakeFiles/toxcrypto_shared.dir/build.make:121: libtoxcrypto.1.11.0.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:402: CMakeFiles/toxcrypto_shared.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
2 warnings generated.
[  7%] Linking C executable auto_monolith_test
[  7%] Built target auto_monolith_test
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/zj7bkpp3l4faagan5b566y12ipz7zi3s-libtoxcore-0.1.11.drv' failed with exit code 2
cannot build derivation '/nix/store/51yrcxb3xm577x7cdv8imqblxc53mb5b-qtox-1.15.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/51yrcxb3xm577x7cdv8imqblxc53mb5b-qtox-1.15.0.drv' failed
```
