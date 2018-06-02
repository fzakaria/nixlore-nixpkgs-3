From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.4.14 -> 0.4.15
Date: Sat, 02 Jun 2018 09:04:05 +0000
Message-ID: <41376.c394071878@nixpkgs.nixlore.dev>
In-Reply-To: <41376@nixpkgs.nixlore.dev>
References: <41376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41376#issuecomment-394071878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41376&attempt_id=ec685860-6bde-4231-8b62-408f341fe4f8)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.ipfs

Partial log (click to expand)
```
Cannot nix-instantiate `tests.ipfs' because:
[31;1merror:[0m attribute 'ipfs' in selection path 'tests.ipfs' not found

```
