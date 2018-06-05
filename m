From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2018.05.09 -> 2018.05.31
Date: Tue, 05 Jun 2018 21:56:50 +0000
Message-ID: <41502.c394873532@nixpkgs.nixlore.dev>
In-Reply-To: <41502@nixpkgs.nixlore.dev>
References: <41502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41502#issuecomment-394873532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41502&attempt_id=e0036f21-0ba5-4001-9d4e-5b8892294ea0)

Attempted: wireless-regdb

Partial log (click to expand)
```
install -m 755 -d /nix/store/wxmwg6k8ihigmy2nl5j541qf45p61w4g-wireless-regdb-2018.05.31//share/man//man5/
install -m 644 -t /nix/store/wxmwg6k8ihigmy2nl5j541qf45p61w4g-wireless-regdb-2018.05.31//share/man//man5/ regulatory.bin.5.gz regulatory.db.5.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wxmwg6k8ihigmy2nl5j541qf45p61w4g-wireless-regdb-2018.05.31
gzipping man pages under /nix/store/wxmwg6k8ihigmy2nl5j541qf45p61w4g-wireless-regdb-2018.05.31/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wxmwg6k8ihigmy2nl5j541qf45p61w4g-wireless-regdb-2018.05.31/lib
patching script interpreter paths in /nix/store/wxmwg6k8ihigmy2nl5j541qf45p61w4g-wireless-regdb-2018.05.31
checking for references to /build in /nix/store/wxmwg6k8ihigmy2nl5j541qf45p61w4g-wireless-regdb-2018.05.31...
/nix/store/wxmwg6k8ihigmy2nl5j541qf45p61w4g-wireless-regdb-2018.05.31
```
