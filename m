From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.29.0 -> 1.29.1
Date: Tue, 17 Jul 2018 16:27:11 +0000
Message-ID: <43647.c405643975@nixpkgs.nixlore.dev>
In-Reply-To: <43647@nixpkgs.nixlore.dev>
References: <43647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43647#issuecomment-405643975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43647&attempt_id=6878c532-acbd-4674-bc81-3b695b72bffd)

Attempted: busybox, busybox-sandbox-shell, pkgsMusl.busybox, pkgsMusl.busybox-sandbox-shell

Partial log (click to expand)
```
shrinking /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1/bin/busybox
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1/bin  /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1/sbin
patching script interpreter paths in /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1
checking for references to /build in /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1...
moving /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1/sbin/* to /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1/bin
/nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1
/nix/store/p2hziph1vq6qamnnsjmwnvh0r1wwikzx-busybox-1.29.1
/nix/store/v14axgrai7n5yn01pjz9b4rdv4w9m91w-busybox-1.29.1
/nix/store/s9cfhd5ri2qg67h1jfs39sn591q0dcb0-busybox-1.29.1
```
