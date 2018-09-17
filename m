From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvramtool: init at 4.8.1
Date: Mon, 17 Sep 2018 13:23:19 +0000
Message-ID: <46774.c422013958@nixpkgs.nixlore.dev>
In-Reply-To: <46774@nixpkgs.nixlore.dev>
References: <46774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46774#issuecomment-422013958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46774&attempt_id=12c4ffd1-2026-46bb-87c9-308b6088860d)

Attempted: nvramtool

Partial log (click to expand)
```
make: Leaving directory '/build/coreboot/util/nvramtool'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v7z5y1rfa3m5s7vwprkp449hxzk19b8q-nvramtool-4.8.1
shrinking /nix/store/v7z5y1rfa3m5s7vwprkp449hxzk19b8q-nvramtool-4.8.1/bin/nvramtool
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v7z5y1rfa3m5s7vwprkp449hxzk19b8q-nvramtool-4.8.1/bin
patching script interpreter paths in /nix/store/v7z5y1rfa3m5s7vwprkp449hxzk19b8q-nvramtool-4.8.1
checking for references to /build in /nix/store/v7z5y1rfa3m5s7vwprkp449hxzk19b8q-nvramtool-4.8.1...
/nix/store/v7z5y1rfa3m5s7vwprkp449hxzk19b8q-nvramtool-4.8.1
```
