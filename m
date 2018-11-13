From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Tue, 13 Nov 2018 23:55:46 +0000
Message-ID: <50212.c438484223@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-438484223
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=85304434-a7c7-4e21-97ee-b165bf6681bf)

Attempted: libxml2, qemu, talloc, unscd, vde2

Partial log (click to expand)
```
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/h73hfs1kkr9r8zr8rgjzivdc2ff0azdq-libxml2-2.9.8-bin
/nix/store/yqdyzx4l4jlwxawdcap4fqnfpmbsk6xh-qemu-3.0.0
/nix/store/h50z2qsy9mpl3swqp5pzwp0q6nblc83a-talloc-2.1.14
/nix/store/isbgw2kd3gqbrr05l24562zva9qssz57-unscd-0.53
/nix/store/rxpi1zsicn5dz1k0xvvj1gackbfydhgj-vde2-2.3.2
```
