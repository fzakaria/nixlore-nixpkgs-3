From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180613 -> 0.0.20180620
Date: Sun, 24 Jun 2018 17:29:37 +0000
Message-ID: <42438.c399773011@nixpkgs.nixlore.dev>
In-Reply-To: <42438@nixpkgs.nixlore.dev>
References: <42438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42438#issuecomment-399773011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42438&attempt_id=c397eab3-ac85-4ccc-8eff-dbe615e1a5ff)

Attempted: linuxPackages.wireguard, wireguard-tools

Partial log (click to expand)
```
  INSTALL /build/source/src/wireguard.ko
  DEPMOD  4.14.51
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3ssfk2maka9n97qd7n4kqgzmd1728rmd-wireguard-0.0.20180620
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ssfk2maka9n97qd7n4kqgzmd1728rmd-wireguard-0.0.20180620/lib
patching script interpreter paths in /nix/store/3ssfk2maka9n97qd7n4kqgzmd1728rmd-wireguard-0.0.20180620
checking for references to /build in /nix/store/3ssfk2maka9n97qd7n4kqgzmd1728rmd-wireguard-0.0.20180620...
/nix/store/3ssfk2maka9n97qd7n4kqgzmd1728rmd-wireguard-0.0.20180620
/nix/store/24cw07cl12d8qr5nf1bvcvhrifnca7jh-wireguard-tools-0.0.20180620
```
