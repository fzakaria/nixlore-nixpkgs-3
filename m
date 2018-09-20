From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.3.2 -> 2.3.3
Date: Thu, 20 Sep 2018 22:14:49 +0000
Message-ID: <46989.c423351595@nixpkgs.nixlore.dev>
In-Reply-To: <46989@nixpkgs.nixlore.dev>
References: <46989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46989#issuecomment-423351595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46989&attempt_id=411e9ea0-677a-46e1-8d90-52beadfb97e2)

The following builds were skipped because they don't evaluate on x86_64-linux: libnfsidmap

Partial log (click to expand)
```
Cannot nix-instantiate `libnfsidmap' because:
error: attribute 'libnfsidmap' in selection path 'libnfsidmap' not found

```
