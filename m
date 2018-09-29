From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menumaker: init at 0.99.10
Date: Sat, 29 Sep 2018 03:00:24 +0000
Message-ID: <47507.c425610447@nixpkgs.nixlore.dev>
In-Reply-To: <47507@nixpkgs.nixlore.dev>
References: <47507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47507#issuecomment-425610447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47507&attempt_id=990eabb6-8c08-43f6-9a17-c8b92ee075ae)

Attempted: menumaker

Partial log (click to expand)
```
make[1]: Leaving directory '/build/menumaker-0.99.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/krvxc0c8n4ndgqsig2l9whg3nb71653r-menumaker-0.99.10
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/krvxc0c8n4ndgqsig2l9whg3nb71653r-menumaker-0.99.10/bin
patching script interpreter paths in /nix/store/krvxc0c8n4ndgqsig2l9whg3nb71653r-menumaker-0.99.10
/nix/store/krvxc0c8n4ndgqsig2l9whg3nb71653r-menumaker-0.99.10/bin/mmaker: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python"
checking for references to /build in /nix/store/krvxc0c8n4ndgqsig2l9whg3nb71653r-menumaker-0.99.10...
wrapping `/nix/store/krvxc0c8n4ndgqsig2l9whg3nb71653r-menumaker-0.99.10/bin/mmaker'...
/nix/store/krvxc0c8n4ndgqsig2l9whg3nb71653r-menumaker-0.99.10
```
