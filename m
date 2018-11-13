From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero: 0.13.0.3 -> 0.13.0.4
Date: Tue, 13 Nov 2018 21:42:45 +0000
Message-ID: <50319.c438448895@nixpkgs.nixlore.dev>
In-Reply-To: <50319@nixpkgs.nixlore.dev>
References: <50319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50319#issuecomment-438448895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50319&attempt_id=146c30a4-0a9b-4070-a9bc-f629a176d16d)

Attempted: monero-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0gwmi9c7kwjfqp1ydz89vjjczmgc84mr-monero-gui-0.13.0.3
shrinking /nix/store/0gwmi9c7kwjfqp1ydz89vjjczmgc84mr-monero-gui-0.13.0.3/bin/monero-wallet-gui
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0gwmi9c7kwjfqp1ydz89vjjczmgc84mr-monero-gui-0.13.0.3/bin
patching script interpreter paths in /nix/store/0gwmi9c7kwjfqp1ydz89vjjczmgc84mr-monero-gui-0.13.0.3
checking for references to /build in /nix/store/0gwmi9c7kwjfqp1ydz89vjjczmgc84mr-monero-gui-0.13.0.3...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/0gwmi9c7kwjfqp1ydz89vjjczmgc84mr-monero-gui-0.13.0.3
```
