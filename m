From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.{spl,zfs}: 0.7.11 -> 0.7.12
Date: Fri, 16 Nov 2018 17:13:07 +0000
Message-ID: <50460.c439462207@nixpkgs.nixlore.dev>
In-Reply-To: <50460@nixpkgs.nixlore.dev>
References: <50460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50460#issuecomment-439462207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50460&attempt_id=587b0e36-3f51-4180-8f09-40d99c85ea24)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.zfs

Partial log (click to expand)
```
Cannot nix-instantiate `tests.zfs' because:
error: attribute 'zfs' in selection path 'tests.zfs' not found

```
