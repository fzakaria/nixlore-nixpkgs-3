From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: incorporate 4k-alignment option patch
Date: Sat, 17 Nov 2018 15:42:14 +0000
Message-ID: <49200.c439626199@nixpkgs.nixlore.dev>
In-Reply-To: <49200@nixpkgs.nixlore.dev>
References: <49200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49200#issuecomment-439626199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49200&attempt_id=7e5b9797-f64b-4526-93c1-a96bb3014518)

The following builds were skipped because they don't evaluate on x86_64-linux: mksquashfs

Partial log (click to expand)
```
Cannot nix-instantiate `mksquashfs' because:
error: attribute 'mksquashfs' in selection path 'mksquashfs' not found

```
