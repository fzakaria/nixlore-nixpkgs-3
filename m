From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Sun, 16 Sep 2018 17:13:55 +0000
Message-ID: <46753.c421798222@nixpkgs.nixlore.dev>
In-Reply-To: <46753@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#issuecomment-421798222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46753&attempt_id=6a161996-75b6-415e-831b-6358cdb6ef40)

Attempted: openspin

Partial log (click to expand)
```
no check/test target in Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6jvzxay43crkind6yz5bxnnc7bdmy6wr-openspin-unstable-2018-02-26
shrinking /nix/store/6jvzxay43crkind6yz5bxnnc7bdmy6wr-openspin-unstable-2018-02-26/bin/openspin
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6jvzxay43crkind6yz5bxnnc7bdmy6wr-openspin-unstable-2018-02-26/bin
patching script interpreter paths in /nix/store/6jvzxay43crkind6yz5bxnnc7bdmy6wr-openspin-unstable-2018-02-26
checking for references to /build in /nix/store/6jvzxay43crkind6yz5bxnnc7bdmy6wr-openspin-unstable-2018-02-26...
/nix/store/6jvzxay43crkind6yz5bxnnc7bdmy6wr-openspin-unstable-2018-02-26
```
