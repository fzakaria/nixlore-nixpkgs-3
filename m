From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Mon, 01 Oct 2018 23:34:27 +0000
Message-ID: <46753.c426098188@nixpkgs.nixlore.dev>
In-Reply-To: <46753@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#issuecomment-426098188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46753&attempt_id=b4a07254-40c2-4b32-a21b-20b87af721ec)

Attempted: openspin

Partial log (click to expand)
```
no check/test target in Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/23p2yvy1hfhzfgdyvvky7wj0pci46q4m-openspin-unstable-2018-10-01
shrinking /nix/store/23p2yvy1hfhzfgdyvvky7wj0pci46q4m-openspin-unstable-2018-10-01/bin/openspin
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/23p2yvy1hfhzfgdyvvky7wj0pci46q4m-openspin-unstable-2018-10-01/bin
patching script interpreter paths in /nix/store/23p2yvy1hfhzfgdyvvky7wj0pci46q4m-openspin-unstable-2018-10-01
checking for references to /build in /nix/store/23p2yvy1hfhzfgdyvvky7wj0pci46q4m-openspin-unstable-2018-10-01...
/nix/store/23p2yvy1hfhzfgdyvvky7wj0pci46q4m-openspin-unstable-2018-10-01
```
