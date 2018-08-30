From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtirpc: 1.0.3 -> 1.1.4
Date: Thu, 30 Aug 2018 21:41:05 +0000
Message-ID: <45815.c417476106@nixpkgs.nixlore.dev>
In-Reply-To: <45815@nixpkgs.nixlore.dev>
References: <45815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45815#issuecomment-417476106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45815&attempt_id=e8db0b6f-70ee-4037-b1d3-48695e1346c7)

The following builds were skipped because they don't evaluate on x86_64-linux: libtirpc

Partial log (click to expand)
```
Cannot nix-instantiate `libtirpc' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
