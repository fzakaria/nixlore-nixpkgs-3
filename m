From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix icc profile validation
Date: Fri, 05 Oct 2018 06:59:13 +0000
Message-ID: <47903.c427265537@nixpkgs.nixlore.dev>
In-Reply-To: <47903@nixpkgs.nixlore.dev>
References: <47903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47903#issuecomment-427265537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47903&attempt_id=d299f304-05e6-45d8-9916-1a10d0bc4345)

Attempted: ghostscript

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mfw6kyiryxyc2khjxgf78l38vrll9bkj-ghostscript-9.24-man
gzipping man pages under /nix/store/mfw6kyiryxyc2khjxgf78l38vrll9bkj-ghostscript-9.24-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mfw6kyiryxyc2khjxgf78l38vrll9bkj-ghostscript-9.24-man
checking for references to /build in /nix/store/mfw6kyiryxyc2khjxgf78l38vrll9bkj-ghostscript-9.24-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/c2136mql4l417wdvfrlgg7cc7437f6mc-ghostscript-9.24-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c2136mql4l417wdvfrlgg7cc7437f6mc-ghostscript-9.24-doc
checking for references to /build in /nix/store/c2136mql4l417wdvfrlgg7cc7437f6mc-ghostscript-9.24-doc...
/nix/store/yh5afax8jsidcz2354n8rz880z76n8kg-ghostscript-9.24
```
