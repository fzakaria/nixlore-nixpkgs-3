From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscope: init at 1.4.1
Date: Thu, 12 Jul 2018 22:17:33 +0000
Message-ID: <43438.c404668204@nixpkgs.nixlore.dev>
In-Reply-To: <43438@nixpkgs.nixlore.dev>
References: <43438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43438#issuecomment-404668204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43438&attempt_id=ad9054df-ec37-40dc-acae-3180363b695b)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.xscope

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.xscope' because:
[31;1merror:[0m Musl libc only supports Linux systems.

```
