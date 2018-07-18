From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npth: 1.5 -> 1.6
Date: Wed, 18 Jul 2018 21:52:05 +0000
Message-ID: <43719.c406085798@nixpkgs.nixlore.dev>
In-Reply-To: <43719@nixpkgs.nixlore.dev>
References: <43719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43719#issuecomment-406085798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43719&attempt_id=2a182077-7824-4c5a-b196-55c2fe30afde)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.gnupg

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.gnupg' because:
[31;1merror:[0m Musl libc only supports Linux systems.

```
