From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrgcc: 5.4.0 -> 7.3.0
Date: Thu, 22 Mar 2018 18:20:47 +0000
Message-ID: <37633.c375409177@nixpkgs.nixlore.dev>
In-Reply-To: <37633@nixpkgs.nixlore.dev>
References: <37633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37633#issuecomment-375409177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37633&attempt_id=6c5ac018-d789-4b00-9093-9b7276b0c6a3)

Attempted: microscheme, avrdudess, simavr, avrlibc

Partial log (click to expand)
```
shrinking /nix/store/gprgv19yhqz6nrrzgjg1acsj7qa76piq-simavr-1.5/bin/simavr
shrinking /nix/store/gprgv19yhqz6nrrzgjg1acsj7qa76piq-simavr-1.5/lib/libsimavr.so.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gprgv19yhqz6nrrzgjg1acsj7qa76piq-simavr-1.5/lib  /nix/store/gprgv19yhqz6nrrzgjg1acsj7qa76piq-simavr-1.5/bin
patching script interpreter paths in /nix/store/gprgv19yhqz6nrrzgjg1acsj7qa76piq-simavr-1.5
checking for references to /tmp/nix-build-simavr-1.5.drv-0 in /nix/store/gprgv19yhqz6nrrzgjg1acsj7qa76piq-simavr-1.5...
/nix/store/289lkfzlql1pp53g9a0vca7cr8l0iclj-microscheme-0.9.3
/nix/store/9rr4m0fzw4dxis8mq36p5hjzrs79yfm3-avrdudess-2.2.20140102
/nix/store/gprgv19yhqz6nrrzgjg1acsj7qa76piq-simavr-1.5
/nix/store/bgqb7ssj1mgw6silk572hgx16wg58rlh-avr-libc-2.0.0
```
