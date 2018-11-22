From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 18:10:37 +0000
Message-ID: <50835.c441097699@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441097699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=f06342b9-dfd2-412d-b0a4-44c570adf7f6)

Attempted: pkgsCross.aarch64-multiplatform.direnv

Partial log (click to expand)
```
strip is /nix/store/br51frm28n8n85bs9wrcx6g8rpa42ain-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q6lsqp44mcbm034dwz1zdkm08rkcqnpn-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/q6lsqp44mcbm034dwz1zdkm08rkcqnpn-direnv-2.17.0-bin
checking for references to /build/ in /nix/store/q6lsqp44mcbm034dwz1zdkm08rkcqnpn-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/kv4mr1anasrcbqr1457ayl5siz5r341y-direnv-2.17.0
strip is /nix/store/br51frm28n8n85bs9wrcx6g8rpa42ain-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kv4mr1anasrcbqr1457ayl5siz5r341y-direnv-2.17.0
checking for references to /build/ in /nix/store/kv4mr1anasrcbqr1457ayl5siz5r341y-direnv-2.17.0...
/nix/store/q6lsqp44mcbm034dwz1zdkm08rkcqnpn-direnv-2.17.0-bin
```
