From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: enable pie hardening with musl
Date: Wed, 07 Nov 2018 15:47:12 +0000
Message-ID: <49704.c436669371@nixpkgs.nixlore.dev>
In-Reply-To: <49704@nixpkgs.nixlore.dev>
References: <49704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49704#issuecomment-436669371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49704&attempt_id=152d54c0-a562-44cf-b6ae-563f4e270d75)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.bash

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.bash' because:
error: Musl libc only supports Linux systems.

```
