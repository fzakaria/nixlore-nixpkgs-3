From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.44.2 -> 1.44.3
Date: Thu, 12 Jul 2018 01:43:50 +0000
Message-ID: <43352.c404362923@nixpkgs.nixlore.dev>
In-Reply-To: <43352@nixpkgs.nixlore.dev>
References: <43352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43352#issuecomment-404362923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43352&attempt_id=ed77fe71-a987-47a4-9948-c097890f509f)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.e2fsprogs

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.e2fsprogs' because:
[31;1merror:[0m Musl libc only supports Linux systems.

```
