From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.7p1 -> 7.9p1
Date: Sun, 21 Oct 2018 15:57:59 +0000
Message-ID: <48784.c431680552@nixpkgs.nixlore.dev>
In-Reply-To: <48784@nixpkgs.nixlore.dev>
References: <48784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48784#issuecomment-431680552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48784&attempt_id=f40dec51-adf5-4fd7-b516-c4fe4a664c42)

Attempted: openssh

Partial log (click to expand)
```
building '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv'...
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/ic9jk332yd71lwvgdwsi8jh4jjmw5j63-cctools-binutils-darwin-wrapper/nix-support/setup-hook: fork: Resource temporarily unavailable
builder for '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv' failed with exit code 254
cannot build derivation '/nix/store/5yhqvcs98jw8v1gi18w1wankybcvisn4-openssh-7.9p1.tar.gz.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rcinfnz94wwy0a52mq8z23xkjvdqywc0-openssh-7.9p1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/rcinfnz94wwy0a52mq8z23xkjvdqywc0-openssh-7.9p1.drv' failed
```
