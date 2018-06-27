From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable fortify and stackprotector hardening for spl/zfs.
Date: Wed, 27 Jun 2018 14:27:41 +0000
Message-ID: <42654.c400691884@nixpkgs.nixlore.dev>
In-Reply-To: <42654@nixpkgs.nixlore.dev>
References: <42654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42654#issuecomment-400691884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42654&attempt_id=e486e31c-7b4f-41bf-84ac-b62fb4a64ae4)

The following builds were skipped because they don't evaluate on x86_64-darwin: kernelPackages.zfs

Partial log (click to expand)
```
Cannot nix-instantiate `kernelPackages.zfs' because:
[31;1merror:[0m attribute 'kernelPackages' in selection path 'kernelPackages.zfs' not found

```
