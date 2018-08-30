From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libircclient: 1.9 -> 1.10
Date: Thu, 30 Aug 2018 22:19:21 +0000
Message-ID: <45821.c417485742@nixpkgs.nixlore.dev>
In-Reply-To: <45821@nixpkgs.nixlore.dev>
References: <45821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45821#issuecomment-417485742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45821&attempt_id=fd461733-4da5-4b43-bb6d-a092cb7ba0b5)

The following builds were skipped because they don't evaluate on x86_64-linux: libircclient

Partial log (click to expand)
```
Cannot nix-instantiate `libircclient' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
