From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180519 -> 0.0.20180524
Date: Mon, 28 May 2018 12:54:28 +0000
Message-ID: <41031.c392519639@nixpkgs.nixlore.dev>
In-Reply-To: <41031@nixpkgs.nixlore.dev>
References: <41031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41031#issuecomment-392519639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41031&attempt_id=e3e7704f-49fd-4721-a09e-4d886e49566a)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i7k8xv4qndhn0g0jizxs8ry0bd3g1i0b-wireguard-tools-0.0.20180524
shrinking /nix/store/i7k8xv4qndhn0g0jizxs8ry0bd3g1i0b-wireguard-tools-0.0.20180524/bin/wg
gzipping man pages under /nix/store/i7k8xv4qndhn0g0jizxs8ry0bd3g1i0b-wireguard-tools-0.0.20180524/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i7k8xv4qndhn0g0jizxs8ry0bd3g1i0b-wireguard-tools-0.0.20180524/lib  /nix/store/i7k8xv4qndhn0g0jizxs8ry0bd3g1i0b-wireguard-tools-0.0.20180524/bin
patching script interpreter paths in /nix/store/i7k8xv4qndhn0g0jizxs8ry0bd3g1i0b-wireguard-tools-0.0.20180524
/nix/store/i7k8xv4qndhn0g0jizxs8ry0bd3g1i0b-wireguard-tools-0.0.20180524/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/i7k8xv4qndhn0g0jizxs8ry0bd3g1i0b-wireguard-tools-0.0.20180524...
/nix/store/i7k8xv4qndhn0g0jizxs8ry0bd3g1i0b-wireguard-tools-0.0.20180524
```
