From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Stdenv updates
Date: Mon, 16 Jun 2014 08:29:12 +0000
Message-ID: <2798.c46152739@nixpkgs.nixlore.dev>
In-Reply-To: <2798@nixpkgs.nixlore.dev>
References: <2798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2798#issuecomment-46152739
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged! Hydra didn't confirm any larger problems, even on darwin. http://hydra.nixos.org/eval/1126413?compare=1126221

BTW, since yesterday Hydra fails to fetch sources to evaluate

```
command `nix-prefetch-git /home/hydra/data/scm/git/a31adfeed1794441b2cee7fd13a1028cc408b0b4fe79e1fc6de794bd964f3a29 5e16c9428b3acda3614a14b6c2c28488162ec62a' failed with exit status 256 at /nix/store/l4wb4ypbqnm9f07db4p68nq3dblzs1jp-hydra-0.1pre1717-1306291/libexec/hydra/lib/Hydra/Helper/Nix.pm line 543.
```
