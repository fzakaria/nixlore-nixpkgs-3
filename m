From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbrt: 2017-01-12 -> 2018-08-15; cmake 3.12 compatibility
Date: Fri, 31 Aug 2018 14:09:44 +0000
Message-ID: <45863.c417676127@nixpkgs.nixlore.dev>
In-Reply-To: <45863@nixpkgs.nixlore.dev>
References: <45863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45863#issuecomment-417676127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45863&attempt_id=00836c16-bb26-4c20-8ef8-37aa2fc5dcb1)

The following builds were skipped because they don't evaluate on x86_64-linux: pbrt

Partial log (click to expand)
```
Cannot nix-instantiate `pbrt' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
