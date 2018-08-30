From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-utils: 2.1.1 -> 2.3.2, integrate libnfsidmap
Date: Thu, 30 Aug 2018 18:16:40 +0000
Message-ID: <45748.c417417452@nixpkgs.nixlore.dev>
In-Reply-To: <45748@nixpkgs.nixlore.dev>
References: <45748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45748#issuecomment-417417452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45748&attempt_id=1b9f54c6-d8dd-4bcb-8c41-dd26e7e84d24)

The following builds were skipped because they don't evaluate on x86_64-linux: nfsutils

Partial log (click to expand)
```
Cannot nix-instantiate `nfsutils' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
