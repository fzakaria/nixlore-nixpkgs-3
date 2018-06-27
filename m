From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable fortify and stackprotector hardening for spl/zfs.
Date: Wed, 27 Jun 2018 14:28:01 +0000
Message-ID: <42654.c400692086@nixpkgs.nixlore.dev>
In-Reply-To: <42654@nixpkgs.nixlore.dev>
References: <42654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42654#issuecomment-400692086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42654&attempt_id=dabee252-d65d-407e-a8cb-f08146465b43)

The following builds were skipped because they don't evaluate on x86_64-linux: kernelPackages.zfs

Partial log (click to expand)
```
Cannot nix-instantiate `kernelPackages.zfs' because:
error: attribute 'kernelPackages' in selection path 'kernelPackages.zfs' not found

```
