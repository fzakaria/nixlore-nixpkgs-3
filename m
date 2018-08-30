From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.1.1 -> 2.3.2
Date: Thu, 30 Aug 2018 20:23:41 +0000
Message-ID: <45807.c417455055@nixpkgs.nixlore.dev>
In-Reply-To: <45807@nixpkgs.nixlore.dev>
References: <45807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45807#issuecomment-417455055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45807&attempt_id=309993c0-2c13-4197-a2b3-688bd1af1e90)

The following builds were skipped because they don't evaluate on x86_64-linux: nfs-utils

Partial log (click to expand)
```
Cannot nix-instantiate `nfs-utils' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
