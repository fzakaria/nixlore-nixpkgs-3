From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.0.3p1 -> 6.4.0
Date: Sat, 27 Oct 2018 03:42:32 +0000
Message-ID: <48901.c433587565@nixpkgs.nixlore.dev>
In-Reply-To: <48901@nixpkgs.nixlore.dev>
References: <48901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48901#issuecomment-433587565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48901&attempt_id=b3279fed-90b7-4bc1-8aaf-75492a8b23c4)

Attempted: tests.opensmtpd

Partial log (click to expand)
```
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
building '/nix/store/kkxl2w04vgxnidszl9a5w2abyljgilxk-unit-qemu-guest-agent.service.drv'...
building '/nix/store/nxkjac8binsadds4wlfzbdryw38bx85r-unit-dbus.service.drv'...
/nix/store/6d6vy9xf3pc3s7zkwznrgs0w968m48hr-vm-test-run-opensmtpd
```
