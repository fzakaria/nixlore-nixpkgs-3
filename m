From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dnscrypt-proxy2 package.
Date: Sun, 08 Jul 2018 21:11:25 +0000
Message-ID: <43227.c403317511@nixpkgs.nixlore.dev>
In-Reply-To: <43227@nixpkgs.nixlore.dev>
References: <43227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43227#issuecomment-403317511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43227&attempt_id=5935cbe5-78dc-418e-8c92-66fccc2840b9)

Attempted: dnscrypt-proxy2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/sfy52y5bid53gwrpmv085sb8raxkdbns-dnscrypt-proxy2-2.0.15-bin/bin
patching script interpreter paths in /nix/store/sfy52y5bid53gwrpmv085sb8raxkdbns-dnscrypt-proxy2-2.0.15-bin
checking for references to /build in /nix/store/sfy52y5bid53gwrpmv085sb8raxkdbns-dnscrypt-proxy2-2.0.15-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/4fvaj3r3f6vqlbwayjbjifqipzhlzi7f-dnscrypt-proxy2-2.0.15
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4fvaj3r3f6vqlbwayjbjifqipzhlzi7f-dnscrypt-proxy2-2.0.15
/nix/store/4fvaj3r3f6vqlbwayjbjifqipzhlzi7f-dnscrypt-proxy2-2.0.15/share/go/src/github.com/jedisct1/dnscrypt-proxy/vendor/github.com/coreos/go-systemd/test: interpreter directive changed from "/bin/bash -e" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash -e"
/nix/store/4fvaj3r3f6vqlbwayjbjifqipzhlzi7f-dnscrypt-proxy2-2.0.15/share/go/src/github.com/jedisct1/dnscrypt-proxy/vendor/github.com/kardianos/service/linux-test-su.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/4fvaj3r3f6vqlbwayjbjifqipzhlzi7f-dnscrypt-proxy2-2.0.15...
/nix/store/sfy52y5bid53gwrpmv085sb8raxkdbns-dnscrypt-proxy2-2.0.15-bin
```
