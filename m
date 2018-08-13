From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siege: build on all Unix
Date: Mon, 13 Aug 2018 14:08:29 +0000
Message-ID: <44985.c412530814@nixpkgs.nixlore.dev>
In-Reply-To: <44985@nixpkgs.nixlore.dev>
References: <44985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44985#issuecomment-412530814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44985&attempt_id=926fda18-d380-4d38-abf3-ce4c6d28e6b6)

The following builds were skipped because they don't evaluate on aarch64-linux: 44985

Partial log (click to expand)
```
Cannot nix-instantiate `44985' because:
error: the expression selected by the selection path '44985' should be a list but is a set

```
