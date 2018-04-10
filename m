From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] MINC ecosystem
Date: Tue, 10 Apr 2018 07:50:10 +0000
Message-ID: <38664.c380007653@nixpkgs.nixlore.dev>
In-Reply-To: <38664@nixpkgs.nixlore.dev>
References: <38664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38664#issuecomment-380007653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38664&attempt_id=90fc4745-dc18-4ac3-a1f9-00fabc19c6dc)

Attempted: c3d

Partial log (click to expand)
```
       ~~~~~~~~~~~~~~~~~
       destImage, srcImage);
       ~~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/cnd_adapters.dir/build.make:639: CMakeFiles/cnd_adapters.dir/adapters/HessianEigenValues.cxx.o] Error 1
[ 91%] Linking CXX static library libcnd_driver.a
[ 91%] Built target cnd_driver
make[1]: *** [CMakeFiles/Makefile2:695: CMakeFiles/cnd_adapters.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/jhrsdjl8bil6j7p7k5vp2m2lq78r8sz5-c3d-1.1.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/jhrsdjl8bil6j7p7k5vp2m2lq78r8sz5-c3d-1.1.0.drv' failed
```
