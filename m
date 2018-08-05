From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180708 -> 0.0.20180802
Date: Sun, 05 Aug 2018 07:22:36 +0000
Message-ID: <44490.c410501293@nixpkgs.nixlore.dev>
In-Reply-To: <44490@nixpkgs.nixlore.dev>
References: <44490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44490#issuecomment-410501293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44490&attempt_id=b37083c7-722b-405c-a5c2-fe5e46557bd6)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d64y4hkwix43dvrw186gwwicm6qk6pg6-wireguard-tools-0.0.20180802
shrinking /nix/store/d64y4hkwix43dvrw186gwwicm6qk6pg6-wireguard-tools-0.0.20180802/bin/wg
gzipping man pages under /nix/store/d64y4hkwix43dvrw186gwwicm6qk6pg6-wireguard-tools-0.0.20180802/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d64y4hkwix43dvrw186gwwicm6qk6pg6-wireguard-tools-0.0.20180802/lib  /nix/store/d64y4hkwix43dvrw186gwwicm6qk6pg6-wireguard-tools-0.0.20180802/bin
patching script interpreter paths in /nix/store/d64y4hkwix43dvrw186gwwicm6qk6pg6-wireguard-tools-0.0.20180802
/nix/store/d64y4hkwix43dvrw186gwwicm6qk6pg6-wireguard-tools-0.0.20180802/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/d64y4hkwix43dvrw186gwwicm6qk6pg6-wireguard-tools-0.0.20180802...
/nix/store/d64y4hkwix43dvrw186gwwicm6qk6pg6-wireguard-tools-0.0.20180802
```
