From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrgcc: 5.4.0 -> 7.3.0
Date: Thu, 22 Mar 2018 16:51:05 +0000
Message-ID: <37633.c375377632@nixpkgs.nixlore.dev>
In-Reply-To: <37633@nixpkgs.nixlore.dev>
References: <37633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37633#issuecomment-375377632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37633&attempt_id=f5d09b27-b5d4-42da-951a-61456201fa6e)

Attempted: avrgcc

Partial log (click to expand)
```
gzipping man pages under /nix/store/hj0ngpa5jz9zvjaqmr6yd93p8awwv666-avr-gcc-7.3.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hj0ngpa5jz9zvjaqmr6yd93p8awwv666-avr-gcc-7.3.0/bin  /nix/store/hj0ngpa5jz9zvjaqmr6yd93p8awwv666-avr-gcc-7.3.0/libexec
patching script interpreter paths in /nix/store/hj0ngpa5jz9zvjaqmr6yd93p8awwv666-avr-gcc-7.3.0
/nix/store/hj0ngpa5jz9zvjaqmr6yd93p8awwv666-avr-gcc-7.3.0/libexec/gcc/avr/7.3.0/install-tools/mkheaders: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/hj0ngpa5jz9zvjaqmr6yd93p8awwv666-avr-gcc-7.3.0/libexec/gcc/avr/7.3.0/install-tools/mkinstalldirs: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/hj0ngpa5jz9zvjaqmr6yd93p8awwv666-avr-gcc-7.3.0/libexec/gcc/avr/7.3.0/install-tools/fixinc.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-avr-gcc-7.3.0.drv-0 in /nix/store/hj0ngpa5jz9zvjaqmr6yd93p8awwv666-avr-gcc-7.3.0...
moving /nix/store/hj0ngpa5jz9zvjaqmr6yd93p8awwv666-avr-gcc-7.3.0/lib64/* to /nix/store/hj0ngpa5jz9zvjaqmr6yd93p8awwv666-avr-gcc-7.3.0/lib
/nix/store/hj0ngpa5jz9zvjaqmr6yd93p8awwv666-avr-gcc-7.3.0
```
