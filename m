From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.3.2 -> 2.3.3
Date: Thu, 20 Sep 2018 22:15:15 +0000
Message-ID: <46989.c423351685@nixpkgs.nixlore.dev>
In-Reply-To: <46989@nixpkgs.nixlore.dev>
References: <46989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46989#issuecomment-423351685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46989&attempt_id=f0b69e27-5361-4e0d-a0f2-f04e37ddf20d)

The following builds were skipped because they don't evaluate on aarch64-linux: libnfsidmap

Partial log (click to expand)
```
Cannot nix-instantiate `libnfsidmap' because:
error: attribute 'libnfsidmap' in selection path 'libnfsidmap' not found

```
