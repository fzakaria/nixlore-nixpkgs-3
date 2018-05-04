From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.80 -> 1.00.91
Date: Fri, 04 May 2018 20:29:36 +0000
Message-ID: <39963.c386726053@nixpkgs.nixlore.dev>
In-Reply-To: <39963@nixpkgs.nixlore.dev>
References: <39963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39963#issuecomment-386726053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39963&attempt_id=84da524e-ac24-43a9-afb2-63fa0b0f4cae)

Attempted: php56

Partial log (click to expand)
```
/nix/store/vhq33rf4pbvcl005l4ka50im1j69kasd-php-5.6.36/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/vhq33rf4pbvcl005l4ka50im1j69kasd-php-5.6.36/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/vhq33rf4pbvcl005l4ka50im1j69kasd-php-5.6.36/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/vhq33rf4pbvcl005l4ka50im1j69kasd-php-5.6.36...
moving /nix/store/vhq33rf4pbvcl005l4ka50im1j69kasd-php-5.6.36/sbin/* to /nix/store/vhq33rf4pbvcl005l4ka50im1j69kasd-php-5.6.36/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/jxxi1vy3jaclhkzjsh61yg8xnqxwwf9y-php-5.6.36-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jxxi1vy3jaclhkzjsh61yg8xnqxwwf9y-php-5.6.36-dev
checking for references to /build in /nix/store/jxxi1vy3jaclhkzjsh61yg8xnqxwwf9y-php-5.6.36-dev...
/nix/store/vhq33rf4pbvcl005l4ka50im1j69kasd-php-5.6.36
```
