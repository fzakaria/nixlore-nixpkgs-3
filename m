From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toggldesktop: init at 7.4.231
Date: Mon, 06 Aug 2018 15:19:29 +0000
Message-ID: <44553.c410744984@nixpkgs.nixlore.dev>
In-Reply-To: <44553@nixpkgs.nixlore.dev>
References: <44553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44553#issuecomment-410744984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44553&attempt_id=0530d0f6-074d-4398-a23d-807436238d5f)

Attempted: toggldesktop

Partial log (click to expand)
```
[ 56%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/audio/MultiChannelResampler.cpp.o
[ 56%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/audio/HRTFPanner.cpp.o
[ 56%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/audio/HRTFKernel.cpp.o
building of '/nix/store/d0hl8al32jn5zf33r29dc7hhcr5mhr5a-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/i2713lf66cy9s22sni98s3yjd1f978ff-qt-oauth-lib-20180521.233208.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gdq3y954hqkpk19yfnbghsgz9pbbakh1-toggldesktop-7.4.231-unwrapped.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bl6albfybsamh8nyn3qiyiqavqv7xchk-toggldesktop-wrapped.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/122zgb9h50kvjbgr6z8vk4y7rc3ahizh-toggldesktop.desktop.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i9r6inz3pgbfjyc1x555nqf7zia23mcv-toggldesktop-7.4.231.drv': 2 dependencies couldn't be built
error: build of '/nix/store/i9r6inz3pgbfjyc1x555nqf7zia23mcv-toggldesktop-7.4.231.drv' failed
```
