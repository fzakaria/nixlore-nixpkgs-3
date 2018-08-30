From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-utils: 2.1.1 -> 2.3.2, integrate libnfsidmap
Date: Thu, 30 Aug 2018 18:20:02 +0000
Message-ID: <45748.c417418562@nixpkgs.nixlore.dev>
In-Reply-To: <45748@nixpkgs.nixlore.dev>
References: <45748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45748#issuecomment-417418562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45748&attempt_id=a53e7537-c6a9-462a-a65e-6277b336825f)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.nfs4

Partial log (click to expand)
```
Cannot nix-instantiate `tests.nfs4' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
