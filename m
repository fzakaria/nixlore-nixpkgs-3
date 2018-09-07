From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: enable and fix tests
Date: Fri, 07 Sep 2018 23:06:12 +0000
Message-ID: <46346.c419589105@nixpkgs.nixlore.dev>
In-Reply-To: <46346@nixpkgs.nixlore.dev>
References: <46346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46346#issuecomment-419589105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46346&attempt_id=acc7a885-081d-48f9-a653-268e23c9e795)

Attempted: cryptsetup

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j7r096kskcd76d4nay6c2wrsj62wnd2a-cryptsetup-2.0.4-dev/lib
patching script interpreter paths in /nix/store/j7r096kskcd76d4nay6c2wrsj62wnd2a-cryptsetup-2.0.4-dev
checking for references to /build in /nix/store/j7r096kskcd76d4nay6c2wrsj62wnd2a-cryptsetup-2.0.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/bb5ml213cxf0jm5aiqi5h48dbsqnak0i-cryptsetup-2.0.4-man
gzipping man pages under /nix/store/bb5ml213cxf0jm5aiqi5h48dbsqnak0i-cryptsetup-2.0.4-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bb5ml213cxf0jm5aiqi5h48dbsqnak0i-cryptsetup-2.0.4-man
checking for references to /build in /nix/store/bb5ml213cxf0jm5aiqi5h48dbsqnak0i-cryptsetup-2.0.4-man...
/nix/store/lchayw7fghmr3x1c877hcbqjyzj39g1n-cryptsetup-2.0.4
```
