From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: 2.32 -> 2.32.1
Date: Tue, 17 Jul 2018 01:48:23 +0000
Message-ID: <43646.c405433301@nixpkgs.nixlore.dev>
In-Reply-To: <43646@nixpkgs.nixlore.dev>
References: <43646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43646#issuecomment-405433301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43646&attempt_id=398ab8e5-58c5-42bb-a903-4b1aef8e7f08)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.utillinux

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.utillinux' because:
[31;1merror:[0m Musl libc only supports Linux systems.

```
