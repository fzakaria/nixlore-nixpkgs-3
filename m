From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strelka: init 2.9.5
Date: Sun, 19 Aug 2018 10:14:50 +0000
Message-ID: <44250.c414117544@nixpkgs.nixlore.dev>
In-Reply-To: <44250@nixpkgs.nixlore.dev>
References: <44250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44250#issuecomment-414117544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44250&attempt_id=aa0e71ff-1a3a-4e20-91e4-2a0782b9c141)

Attempted: strelka

Partial log (click to expand)
```
[  0%] Built target strelka_buildtime_config
Scanning dependencies of target strelka_cxx_buildtime_config
[  0%] Built target strelka_cxx_buildtime_config
Scanning dependencies of target strelka_bgzfx
[  0%] Building bgzf_extras
make[2]: *** [redist/CMakeFiles/strelka_bgzfx.dir/build.make:63: redist/bgzf_extras-v0.1/bgzf_cat] Error 2
make[1]: *** [CMakeFiles/Makefile2:209: redist/CMakeFiles/strelka_bgzfx.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/601swdzp9i310r4kkpshx4dh0x574bdw-strelka-2.9.5.drv' failed with exit code 2
error: build of '/nix/store/601swdzp9i310r4kkpshx4dh0x574bdw-strelka-2.9.5.drv' failed
```
