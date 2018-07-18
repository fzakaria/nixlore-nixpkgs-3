From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcm: 1.3.1 -> 1.3.3
Date: Wed, 18 Jul 2018 13:17:22 +0000
Message-ID: <43734.c405926690@nixpkgs.nixlore.dev>
In-Reply-To: <43734@nixpkgs.nixlore.dev>
References: <43734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43734#issuecomment-405926690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43734&attempt_id=cad1ac6d-b6ee-4d42-9e77-bbab5f7b732c)

The following builds were skipped because they don't evaluate on x86_64-linux: rcm

Partial log (click to expand)
```
Cannot nix-instantiate `rcm' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
