From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.29.0 -> 1.29.1
Date: Tue, 17 Jul 2018 16:24:06 +0000
Message-ID: <43647.c405642972@nixpkgs.nixlore.dev>
In-Reply-To: <43647@nixpkgs.nixlore.dev>
References: <43647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43647#issuecomment-405642972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43647&attempt_id=e281760f-9ffa-406b-9ad6-b2ef6e53c12e)

The following builds were skipped because they don't evaluate on x86_64-darwin: busybox, busybox-sandbox-shell, pkgsMusl.busybox, pkgsMusl.busybox-sandbox-shell

Partial log (click to expand)
```
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


Cannot nix-instantiate `pkgsMusl.busybox' because:
[31;1merror:[0m Musl libc only supports Linux systems.

Cannot nix-instantiate `pkgsMusl.busybox-sandbox-shell' because:
[31;1merror:[0m Musl libc only supports Linux systems.

```
