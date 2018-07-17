From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.29.0 -> 1.29.1
Date: Tue, 17 Jul 2018 01:48:48 +0000
Message-ID: <43647.c405433374@nixpkgs.nixlore.dev>
In-Reply-To: <43647@nixpkgs.nixlore.dev>
References: <43647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43647#issuecomment-405433374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43647&attempt_id=1d6b18aa-4711-4aff-9e63-7cafe4591a4e)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.utillinux

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.utillinux' because:
[31;1merror:[0m Musl libc only supports Linux systems.

```
