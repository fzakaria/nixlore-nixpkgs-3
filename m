From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable fortify and stackprotector hardening for spl/zfs.
Date: Wed, 27 Jun 2018 14:27:57 +0000
Message-ID: <42654.c400692039@nixpkgs.nixlore.dev>
In-Reply-To: <42654@nixpkgs.nixlore.dev>
References: <42654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42654#issuecomment-400692039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42654&attempt_id=ac27fed4-9107-453c-a310-d500cf231772)

The following builds were skipped because they don't evaluate on aarch64-linux: kernelPackages.zfs

Partial log (click to expand)
```
Cannot nix-instantiate `kernelPackages.zfs' because:
error: attribute 'kernelPackages' in selection path 'kernelPackages.zfs' not found

```
