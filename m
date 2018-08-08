From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: fix build w/ncurses, which is ncursesw
Date: Wed, 08 Aug 2018 14:00:17 +0000
Message-ID: <44719.c411415756@nixpkgs.nixlore.dev>
In-Reply-To: <44719@nixpkgs.nixlore.dev>
References: <44719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44719#issuecomment-411415756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44719&attempt_id=b6e7f250-9abf-409d-82d8-75d808933261)

The following builds were skipped because they don't evaluate on x86_64-linux: utillinux

Partial log (click to expand)
```
Cannot nix-instantiate `utillinux' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
