From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Clean up platform conditionals
Date: Sat, 24 Feb 2018 08:19:35 +0000
Message-ID: <35450.c368210507@nixpkgs.nixlore.dev>
In-Reply-To: <35450@nixpkgs.nixlore.dev>
References: <35450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35450#issuecomment-368210507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35450&attempt_id=0b5fc27f-c0e4-47b2-8725-9ee9e0ae2bbd)

Partial log (click to expand)
```
cannot build derivation '/nix/store/x8kg2z0wzqhmd1a7vsj4j1lba94hlfai-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6klpzkg42ik557195k563zm5r76sdi6z-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/z689fa6lk02wlv7vgdh1kz94w7q4di5r-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/biam5gxmaxz0w1i1kldnj4gc9i0fdcf7-libpng-apng-1.6.34.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jncbhqasqbpr3474jbfq47y39varvfm4-unzip-6.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hw3fpbqzldx68irn1fm1cnl3p3by95k0-which-2.21.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sddwz2zaslwm2rmn74imngy8jz2x3v8f-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/p9za9v427w7c36mvyhc9js8p1vqnr8wa-freetype-2.7.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/20a1ybgzwnkav2s53vhshw6d777pwnrf-zulu1.8.0_121-8.20.0.5.drv': 5 dependencies couldn't be built
error: build of '/nix/store/20a1ybgzwnkav2s53vhshw6d777pwnrf-zulu1.8.0_121-8.20.0.5.drv' failed
```
