From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: initialConfig option + fixes
Date: Wed, 25 Jul 2018 17:21:47 +0000
Message-ID: <43089.c407831418@nixpkgs.nixlore.dev>
In-Reply-To: <43089@nixpkgs.nixlore.dev>
References: <43089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43089#issuecomment-407831418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43089&attempt_id=37a11171-d152-4348-bcaf-ca23738f5efa)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.ipfs

Partial log (click to expand)
```
Cannot nix-instantiate `tests.ipfs' because:
error: attribute 'ipfs' in selection path 'tests.ipfs' not found

```
