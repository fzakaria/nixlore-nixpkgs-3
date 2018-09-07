From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 2.3.12 -> 2.3.13
Date: Fri, 07 Sep 2018 09:52:18 +0000
Message-ID: <46308.c419387274@nixpkgs.nixlore.dev>
In-Reply-To: <46308@nixpkgs.nixlore.dev>
References: <46308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46308#issuecomment-419387274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46308&attempt_id=1329221f-f488-4114-9e17-6d3f949ed892)

Attempted: bear

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nlkz4vm32816b9hphb7wxwi12fqjcw6k-bear-2.3.13
shrinking /nix/store/nlkz4vm32816b9hphb7wxwi12fqjcw6k-bear-2.3.13/lib/bear/libear.so
gzipping man pages under /nix/store/nlkz4vm32816b9hphb7wxwi12fqjcw6k-bear-2.3.13/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nlkz4vm32816b9hphb7wxwi12fqjcw6k-bear-2.3.13/lib  /nix/store/nlkz4vm32816b9hphb7wxwi12fqjcw6k-bear-2.3.13/bin
patching script interpreter paths in /nix/store/nlkz4vm32816b9hphb7wxwi12fqjcw6k-bear-2.3.13
/nix/store/nlkz4vm32816b9hphb7wxwi12fqjcw6k-bear-2.3.13/bin/bear: interpreter directive changed from "/usr/bin/env python" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python"
checking for references to /build in /nix/store/nlkz4vm32816b9hphb7wxwi12fqjcw6k-bear-2.3.13...
/nix/store/nlkz4vm32816b9hphb7wxwi12fqjcw6k-bear-2.3.13
```
