From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twa: 1.3.1 -> 1.5.1
Date: Tue, 02 Oct 2018 18:28:27 +0000
Message-ID: <47675.c426381622@nixpkgs.nixlore.dev>
In-Reply-To: <47675@nixpkgs.nixlore.dev>
References: <47675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47675#issuecomment-426381622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47675&attempt_id=c2c1a3c4-e330-4929-80c8-4a829ddcace6)

Attempted: twa

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i9l8cfphiahjncqll4mca6plv67lpmbz-twa-1.5.1
gzipping man pages under /nix/store/i9l8cfphiahjncqll4mca6plv67lpmbz-twa-1.5.1/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i9l8cfphiahjncqll4mca6plv67lpmbz-twa-1.5.1/bin
patching script interpreter paths in /nix/store/i9l8cfphiahjncqll4mca6plv67lpmbz-twa-1.5.1
/nix/store/i9l8cfphiahjncqll4mca6plv67lpmbz-twa-1.5.1/bin/.twa-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/i9l8cfphiahjncqll4mca6plv67lpmbz-twa-1.5.1/bin/tscore: interpreter directive changed from "/usr/bin/awk -f" to "/nix/store/yliqnj3p85ch7qd0s0a50jgw3rs79hcj-gawk-4.2.1/bin/awk -f"
checking for references to /build in /nix/store/i9l8cfphiahjncqll4mca6plv67lpmbz-twa-1.5.1...
/nix/store/i9l8cfphiahjncqll4mca6plv67lpmbz-twa-1.5.1
```
