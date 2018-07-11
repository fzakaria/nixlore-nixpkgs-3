From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180625 -> 0.0.20180708
Date: Wed, 11 Jul 2018 08:33:13 +0000
Message-ID: <43318.c404089265@nixpkgs.nixlore.dev>
In-Reply-To: <43318@nixpkgs.nixlore.dev>
References: <43318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43318#issuecomment-404089265
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43318&attempt_id=9a8804cd-232e-45e2-91b7-50e5d9e1db63)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/psjg3a136hc6zbv00ajk0ylh60ndw89v-wireguard-tools-0.0.20180708
shrinking /nix/store/psjg3a136hc6zbv00ajk0ylh60ndw89v-wireguard-tools-0.0.20180708/bin/wg
gzipping man pages under /nix/store/psjg3a136hc6zbv00ajk0ylh60ndw89v-wireguard-tools-0.0.20180708/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/psjg3a136hc6zbv00ajk0ylh60ndw89v-wireguard-tools-0.0.20180708/lib  /nix/store/psjg3a136hc6zbv00ajk0ylh60ndw89v-wireguard-tools-0.0.20180708/bin
patching script interpreter paths in /nix/store/psjg3a136hc6zbv00ajk0ylh60ndw89v-wireguard-tools-0.0.20180708
/nix/store/psjg3a136hc6zbv00ajk0ylh60ndw89v-wireguard-tools-0.0.20180708/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/psjg3a136hc6zbv00ajk0ylh60ndw89v-wireguard-tools-0.0.20180708...
/nix/store/psjg3a136hc6zbv00ajk0ylh60ndw89v-wireguard-tools-0.0.20180708
```
