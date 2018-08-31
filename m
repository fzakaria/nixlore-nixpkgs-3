From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: 1.28 -> 1.32
Date: Fri, 31 Aug 2018 08:17:28 +0000
Message-ID: <45850.c417589962@nixpkgs.nixlore.dev>
In-Reply-To: <45850@nixpkgs.nixlore.dev>
References: <45850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45850#issuecomment-417589962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45850&attempt_id=7dc4f6d3-54c7-4a46-a4ea-6cad4b60ae50)

The following builds were skipped because they don't evaluate on x86_64-linux: libgpgerror

Partial log (click to expand)
```
Cannot nix-instantiate `libgpgerror' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
