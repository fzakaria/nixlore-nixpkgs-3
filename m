From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier: 20160818 -> 2018-07-08
Date: Fri, 13 Jul 2018 03:09:11 +0000
Message-ID: <43457.c404712580@nixpkgs.nixlore.dev>
In-Reply-To: <43457@nixpkgs.nixlore.dev>
References: <43457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43457#issuecomment-404712580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43457&attempt_id=2c1cc7bd-949d-4d96-a402-2e04cced1f43)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.ab-verifier

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.ab-verifier' because:
[31;1merror:[0m Musl libc only supports Linux systems.

```
