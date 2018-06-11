From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zfs: load encryption keys for all pools
Date: Mon, 11 Jun 2018 15:39:55 +0000
Message-ID: <41846.c396288224@nixpkgs.nixlore.dev>
In-Reply-To: <41846@nixpkgs.nixlore.dev>
References: <41846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41846#issuecomment-396288224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41846&attempt_id=2430ac37-6f77-4ea2-9894-d51b7a736af7)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.zfs

Partial log (click to expand)
```
Cannot nix-instantiate `tests.zfs' because:
error: attribute 'zfs' in selection path 'tests.zfs' not found

```
