From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdd: init at 1.1
Date: Tue, 03 Apr 2018 15:13:36 +0000
Message-ID: <38395.c378285980@nixpkgs.nixlore.dev>
In-Reply-To: <38395@nixpkgs.nixlore.dev>
References: <38395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38395#issuecomment-378285980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38395&attempt_id=4dcf3b08-02b5-4c88-987f-77a132ca337b)

Attempted: pdd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/clzrqm8zgfx42avrmyv6dmncsnyjabsa-pdd-1.1
gzipping man pages under /nix/store/clzrqm8zgfx42avrmyv6dmncsnyjabsa-pdd-1.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/clzrqm8zgfx42avrmyv6dmncsnyjabsa-pdd-1.1/bin
patching script interpreter paths in /nix/store/clzrqm8zgfx42avrmyv6dmncsnyjabsa-pdd-1.1
/nix/store/clzrqm8zgfx42avrmyv6dmncsnyjabsa-pdd-1.1/bin/pdd: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/dm6n8imydr8bdhr4j6l6wwfx8h99h781-python3-3.6.4/bin/python3"
checking for references to /build in /nix/store/clzrqm8zgfx42avrmyv6dmncsnyjabsa-pdd-1.1...
wrapping `/nix/store/clzrqm8zgfx42avrmyv6dmncsnyjabsa-pdd-1.1/bin/pdd'...
/nix/store/clzrqm8zgfx42avrmyv6dmncsnyjabsa-pdd-1.1
```
