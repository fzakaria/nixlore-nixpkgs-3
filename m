From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] MINC ecosystem
Date: Tue, 10 Apr 2018 07:48:39 +0000
Message-ID: <38664.c380007304@nixpkgs.nixlore.dev>
In-Reply-To: <38664@nixpkgs.nixlore.dev>
References: <38664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38664#issuecomment-380007304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38664&attempt_id=74ffb249-2fa0-4a09-812c-e438d3884fab)

Attempted: c3d

Partial log (click to expand)
```
void ImageToImageFilterDefaultCopyInformation(const typename
     ^
2 errors generated.
make[2]: *** [CMakeFiles/cnd_adapters.dir/build.make:639: CMakeFiles/cnd_adapters.dir/adapters/HessianEigenValues.cxx.o] Error 1
make[2]: *** Waiting for unfinished jobs....
8 warnings generated.
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/cnd_adapters.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/4z2xjx9wfla3v6pyz46043gfg3ziqjsl-c3d-1.1.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/4z2xjx9wfla3v6pyz46043gfg3ziqjsl-c3d-1.1.0.drv' failed
```
