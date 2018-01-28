From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] muscle: init at 3.8.31
Date: Sun, 28 Jan 2018 10:44:21 +0000
Message-ID: <34334.r92049542@nixpkgs.nixlore.dev>
In-Reply-To: <34334@nixpkgs.nixlore.dev>
References: <34334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34334#pullrequestreview-92049542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/bash
chmod +x ./mk
./mk
/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/bash: ./mk: /bin/bash: bad interpreter: No such file or directory
make: *** [Makefile:3: muscle] Error 126
builder for '/nix/store/aaj954spib19bc2swpjr2ff7bx92i0bh-muscle-3.8.31.drv' failed with exit code 2
error: build of '/nix/store/aaj954spib19bc2swpjr2ff7bx92i0bh-muscle-3.8.31.drv' failed
```
Full log: https://logs.nix.gsc.io/?key=nixos/nixpkgs.34334
