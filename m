From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srtp: 1.5.4 -> 2.1.0
Date: Tue, 20 Mar 2018 20:18:39 +0000
Message-ID: <37483.c374742297@nixpkgs.nixlore.dev>
In-Reply-To: <37483@nixpkgs.nixlore.dev>
References: <37483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37483#issuecomment-374742297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37483&attempt_id=5b524400-abc1-4661-93e0-0200609fbb35)

Attempted: srtp

Partial log (click to expand)
```
/nix/store/g7vw6knq0d8zczj4z4w2s7wc0j4kg8cv-coreutils-8.29/bin/install -c -d /nix/store/2jyamn09n5pm50f3fv7zhksrg09wphmr-libsrtp-2.1.0/lib/pkgconfig
cp ./libsrtp2.pc /nix/store/2jyamn09n5pm50f3fv7zhksrg09wphmr-libsrtp-2.1.0/lib/pkgconfig/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2jyamn09n5pm50f3fv7zhksrg09wphmr-libsrtp-2.1.0
shrinking /nix/store/2jyamn09n5pm50f3fv7zhksrg09wphmr-libsrtp-2.1.0/lib/libsrtp2.so.1
strip is /nix/store/5x9nfqa9sxj1dr9z8ln8sy9q6mhkkcqs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2jyamn09n5pm50f3fv7zhksrg09wphmr-libsrtp-2.1.0/lib
patching script interpreter paths in /nix/store/2jyamn09n5pm50f3fv7zhksrg09wphmr-libsrtp-2.1.0
checking for references to /tmp/nix-build-libsrtp-2.1.0.drv-0 in /nix/store/2jyamn09n5pm50f3fv7zhksrg09wphmr-libsrtp-2.1.0...
/nix/store/2jyamn09n5pm50f3fv7zhksrg09wphmr-libsrtp-2.1.0
```
