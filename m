From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siege: build on all Unix
Date: Mon, 13 Aug 2018 14:08:44 +0000
Message-ID: <44985.c412530900@nixpkgs.nixlore.dev>
In-Reply-To: <44985@nixpkgs.nixlore.dev>
References: <44985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44985#issuecomment-412530900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44985&attempt_id=10a2be30-c4a4-4ae1-b2d1-6be897d94a84)

The following builds were skipped because they don't evaluate on x86_64-darwin: 44985

Partial log (click to expand)
```
Cannot nix-instantiate `44985' because:
error: the expression selected by the selection path '44985' should be a list but is a set

```
