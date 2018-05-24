From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.2.20 -> 0.3.0
Date: Thu, 24 May 2018 21:03:36 +0000
Message-ID: <41054.c391861437@nixpkgs.nixlore.dev>
In-Reply-To: <41054@nixpkgs.nixlore.dev>
References: <41054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41054#issuecomment-391861437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41054&attempt_id=91b2536d-70a8-4e3e-9dc8-f0a0cf134639)

Attempted: openblas

Partial log (click to expand)
```
Apply anyway? [n]
Skipping patch.
3 out of 3 hunks ignored -- saving rejects to file driver/others/init.c.rej
patching file driver/others/memory.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file driver/others/memory.c.rej
builder for '/nix/store/i53cy800fdhf9r8z8dx7g0rffhwwsh6w-openblas-0.3.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/i53cy800fdhf9r8z8dx7g0rffhwwsh6w-openblas-0.3.0.drv' failed
```
