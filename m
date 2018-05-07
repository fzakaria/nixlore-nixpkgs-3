From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrgcc: 7.3.0 -> 8.1.0
Date: Mon, 07 May 2018 13:41:39 +0000
Message-ID: <40120.c387068360@nixpkgs.nixlore.dev>
In-Reply-To: <40120@nixpkgs.nixlore.dev>
References: <40120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40120#issuecomment-387068360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40120&attempt_id=a7026f74-c88d-4520-a2af-6f05f9866389)

Attempted: avrgcc

Partial log (click to expand)
```
gzipping man pages under /nix/store/hcq3a4b61kpwkw2zrs4bvwb2kavdzc0x-avr-gcc-8.1.0/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hcq3a4b61kpwkw2zrs4bvwb2kavdzc0x-avr-gcc-8.1.0/bin  /nix/store/hcq3a4b61kpwkw2zrs4bvwb2kavdzc0x-avr-gcc-8.1.0/libexec
patching script interpreter paths in /nix/store/hcq3a4b61kpwkw2zrs4bvwb2kavdzc0x-avr-gcc-8.1.0
/nix/store/hcq3a4b61kpwkw2zrs4bvwb2kavdzc0x-avr-gcc-8.1.0/libexec/gcc/avr/8.1.0/install-tools/mkinstalldirs: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/hcq3a4b61kpwkw2zrs4bvwb2kavdzc0x-avr-gcc-8.1.0/libexec/gcc/avr/8.1.0/install-tools/mkheaders: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/hcq3a4b61kpwkw2zrs4bvwb2kavdzc0x-avr-gcc-8.1.0/libexec/gcc/avr/8.1.0/install-tools/fixinc.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/hcq3a4b61kpwkw2zrs4bvwb2kavdzc0x-avr-gcc-8.1.0...
moving /nix/store/hcq3a4b61kpwkw2zrs4bvwb2kavdzc0x-avr-gcc-8.1.0/lib64/* to /nix/store/hcq3a4b61kpwkw2zrs4bvwb2kavdzc0x-avr-gcc-8.1.0/lib
/nix/store/hcq3a4b61kpwkw2zrs4bvwb2kavdzc0x-avr-gcc-8.1.0
```
