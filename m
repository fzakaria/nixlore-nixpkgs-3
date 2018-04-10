From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zfs{Stable,Unstable}: Enospec fix
Date: Tue, 10 Apr 2018 05:56:44 +0000
Message-ID: <38672.c379982881@nixpkgs.nixlore.dev>
In-Reply-To: <38672@nixpkgs.nixlore.dev>
References: <38672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38672#issuecomment-379982881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38672&attempt_id=b88afd02-47bb-43e9-82b0-af272019b1ea)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.zfs

Partial log (click to expand)
```
Cannot nix-instantiate `tests.zfs' because:
[31;1merror:[0m attribute 'zfs' in selection path 'tests.zfs' not found

```
