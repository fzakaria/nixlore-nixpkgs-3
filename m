From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Improve ELF detection for isELF
Date: Sun, 23 Sep 2018 20:49:26 +0000
Message-ID: <47244.c423846816@nixpkgs.nixlore.dev>
In-Reply-To: <47244@nixpkgs.nixlore.dev>
References: <47244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47244#issuecomment-423846816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47244&attempt_id=54f11510-b971-4b87-802c-fa9c88c27765)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/rxzk5xn9z6kl0nb369k6viyvhgb8dmfk-help2man-1.47.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8f197xd0g84qhnbshza7dk9h02sfyd9m-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/cz6d7jr4jgcpls1fg8mgmhi4sbg8waz2-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/i73sd4ffk6b0v6q4lq5vr5ngmnrmwaw1-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7xi0rn6nx4ybqsmcb016m6hkx7vz3gss-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/piwbc2j1afcfij3jn8rxcd6g21fjzd5a-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8imjrs94n7vhxp02jjcjhgv4ma2ng97v-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0ggm5bnahhyb0y821gkzqi1dw54398sm-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hw89904n0k0ix1xhndngwymj745vz12f-stdenv-linux.drv': 23 dependencies couldn't be built
error: build of '/nix/store/hw89904n0k0ix1xhndngwymj745vz12f-stdenv-linux.drv' failed
```
