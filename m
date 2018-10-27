From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gron: 0.5.2 -> 0.6.0
Date: Sat, 27 Oct 2018 16:42:17 +0000
Message-ID: <49282.c433635984@nixpkgs.nixlore.dev>
In-Reply-To: <49282@nixpkgs.nixlore.dev>
References: <49282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49282#issuecomment-433635984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49282&attempt_id=51eeebec-9af3-4838-bfb6-03ff0fa2bdcd)

Attempted: gron

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m89i11yw5i9ss1csmg0idmqr6rayy8kb-gron-0.6.0-bin
shrinking /nix/store/m89i11yw5i9ss1csmg0idmqr6rayy8kb-gron-0.6.0-bin/bin/gron
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m89i11yw5i9ss1csmg0idmqr6rayy8kb-gron-0.6.0-bin/bin
patching script interpreter paths in /nix/store/m89i11yw5i9ss1csmg0idmqr6rayy8kb-gron-0.6.0-bin
checking for references to /build in /nix/store/m89i11yw5i9ss1csmg0idmqr6rayy8kb-gron-0.6.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/m89i11yw5i9ss1csmg0idmqr6rayy8kb-gron-0.6.0-bin
```
