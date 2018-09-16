From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Sun, 16 Sep 2018 18:10:24 +0000
Message-ID: <46753.c421806365@nixpkgs.nixlore.dev>
In-Reply-To: <46753@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#issuecomment-421806365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46753&attempt_id=30605d6e-6864-4251-b4f3-d996fda8dbbf)

Attempted: openspin

Partial log (click to expand)
```
no check/test target in Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p823rvl4866nzk027pci01y3vbz4nrbb-openspin-2018-02-26
shrinking /nix/store/p823rvl4866nzk027pci01y3vbz4nrbb-openspin-2018-02-26/bin/openspin
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p823rvl4866nzk027pci01y3vbz4nrbb-openspin-2018-02-26/bin
patching script interpreter paths in /nix/store/p823rvl4866nzk027pci01y3vbz4nrbb-openspin-2018-02-26
checking for references to /build in /nix/store/p823rvl4866nzk027pci01y3vbz4nrbb-openspin-2018-02-26...
/nix/store/p823rvl4866nzk027pci01y3vbz4nrbb-openspin-2018-02-26
```
