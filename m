From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asio: add old version 1.10.8
Date: Mon, 11 Jun 2018 17:05:04 +0000
Message-ID: <41822.c396314586@nixpkgs.nixlore.dev>
In-Reply-To: <41822@nixpkgs.nixlore.dev>
References: <41822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41822#issuecomment-396314586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41822&attempt_id=82c0d662-70db-4e96-bbfa-95233cac19d6)

Attempted: asio_1_10, asio_1_12

Partial log (click to expand)
```
make[1]: Entering directory '/private/tmp/nix-build-asio-1.10.8.drv-0/asio-1.10.8'
make[2]: Entering directory '/private/tmp/nix-build-asio-1.10.8.drv-0/asio-1.10.8'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-asio-1.10.8.drv-0/asio-1.10.8'
make[1]: Leaving directory '/private/tmp/nix-build-asio-1.10.8.drv-0/asio-1.10.8'
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/w77x56zykapg5yddp4mvcqmgxn9qwjh2-asio-1.10.8
error: build of '/nix/store/9h7i6v0mza9ikq5hk699b3cs9fy3j6yz-asio-1.12.1.drv' failed
```
