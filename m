From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menumaker: init at 0.99.10
Date: Sat, 29 Sep 2018 03:00:23 +0000
Message-ID: <47507.c425610446@nixpkgs.nixlore.dev>
In-Reply-To: <47507@nixpkgs.nixlore.dev>
References: <47507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47507#issuecomment-425610446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47507&attempt_id=7142a973-af2e-49c5-8074-72f2028fdccf)

Attempted: menumaker

Partial log (click to expand)
```
 /nix/store/4x7dp4fkx81bf1iw4kphpbfpick844rs-coreutils-8.29/bin/install -c -m 644  Prophet/Desktop/__init__.py '/nix/store/ak0m809rrhmh7v23j9b1yyrdiky90v61-menumaker-0.99.10/share/menumaker/Prophet/Desktop'
make[2]: Leaving directory '/private/tmp/nix-build-menumaker-0.99.10.drv-0/menumaker-0.99.10'
make[1]: Leaving directory '/private/tmp/nix-build-menumaker-0.99.10.drv-0/menumaker-0.99.10'
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ak0m809rrhmh7v23j9b1yyrdiky90v61-menumaker-0.99.10/bin
patching script interpreter paths in /nix/store/ak0m809rrhmh7v23j9b1yyrdiky90v61-menumaker-0.99.10
/nix/store/ak0m809rrhmh7v23j9b1yyrdiky90v61-menumaker-0.99.10/bin/mmaker: interpreter directive changed from "/usr/bin/env python" to "/nix/store/n1l7rs42a8idw195kqsw0slsg1pbmh17-python-2.7.15/bin/python"
wrapping `/nix/store/ak0m809rrhmh7v23j9b1yyrdiky90v61-menumaker-0.99.10/bin/mmaker'...
/nix/store/ak0m809rrhmh7v23j9b1yyrdiky90v61-menumaker-0.99.10
```
