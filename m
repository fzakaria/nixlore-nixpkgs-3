From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Sun, 16 Sep 2018 17:58:25 +0000
Message-ID: <46753.c421804698@nixpkgs.nixlore.dev>
In-Reply-To: <46753@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#issuecomment-421804698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46753&attempt_id=eff7dd48-7e45-4e70-be48-8f18a16de2f5)

Attempted: openspin

Partial log (click to expand)
```
no check/test target in Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3bf23llnspswjh9dziyh0lgkg2v1771r-openspin-unstable-2018-02-26
shrinking /nix/store/3bf23llnspswjh9dziyh0lgkg2v1771r-openspin-unstable-2018-02-26/bin/openspin
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3bf23llnspswjh9dziyh0lgkg2v1771r-openspin-unstable-2018-02-26/bin
patching script interpreter paths in /nix/store/3bf23llnspswjh9dziyh0lgkg2v1771r-openspin-unstable-2018-02-26
checking for references to /build in /nix/store/3bf23llnspswjh9dziyh0lgkg2v1771r-openspin-unstable-2018-02-26...
/nix/store/3bf23llnspswjh9dziyh0lgkg2v1771r-openspin-unstable-2018-02-26
```
