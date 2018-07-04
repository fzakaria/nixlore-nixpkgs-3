From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.pyunbound: 1.6.0 -> 1.7.3
Date: Wed, 04 Jul 2018 14:28:33 +0000
Message-ID: <42952.c402495073@nixpkgs.nixlore.dev>
In-Reply-To: <42952@nixpkgs.nixlore.dev>
References: <42952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42952#issuecomment-402495073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42952&attempt_id=e61004fb-3973-46cd-b9e3-9e0e990bad3c)

The following builds were skipped because they don't evaluate on aarch64-linux: python27Packages.unbound

Partial log (click to expand)
```
Cannot nix-instantiate `python27Packages.unbound' because:
error: attribute 'unbound' in selection path 'python27Packages.unbound' not found

```
