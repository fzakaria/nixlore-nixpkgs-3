From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lf: 4 -> 5
Date: Sat, 16 Jun 2018 21:40:47 +0000
Message-ID: <42112.c397840309@nixpkgs.nixlore.dev>
In-Reply-To: <42112@nixpkgs.nixlore.dev>
References: <42112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42112#issuecomment-397840309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42112&attempt_id=f022edac-67c2-4a18-bf3f-ed86cb00c3d1)

Attempted: lf

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/1vhmzi3n983az88ygqf64jsvhbzxlh40-lf-5-bin/bin
patching script interpreter paths in /nix/store/1vhmzi3n983az88ygqf64jsvhbzxlh40-lf-5-bin
checking for references to /build in /nix/store/1vhmzi3n983az88ygqf64jsvhbzxlh40-lf-5-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/k69z925r2h3lc2dxyn1v3cr1d5s59pxz-lf-5
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/k69z925r2h3lc2dxyn1v3cr1d5s59pxz-lf-5
/nix/store/k69z925r2h3lc2dxyn1v3cr1d5s59pxz-lf-5/share/go/src/github.com/gokcehan/lf/gen/xbuild.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/k69z925r2h3lc2dxyn1v3cr1d5s59pxz-lf-5/share/go/src/github.com/gokcehan/lf/gen/docstring.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/k69z925r2h3lc2dxyn1v3cr1d5s59pxz-lf-5...
/nix/store/1vhmzi3n983az88ygqf64jsvhbzxlh40-lf-5-bin
```
