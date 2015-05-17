From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: novaImage: infinite recursion when using nix-build (nixos-unstable)
Date: Sun, 17 May 2015 14:26:36 +0000
Message-ID: <7869.c102807785@nixpkgs.nixlore.dev>
In-Reply-To: <7869@nixpkgs.nixlore.dev>
References: <7869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7869#issuecomment-102807785
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cloned the `NixOS/nixpkgs` and ran this command inside the repo:

``` bash
[rzetterberg@nixos:~/development/nix/nixpkgs_inf]$ git fetch origin pull/7272/head
fatal: Couldn't find remote ref pull/7272/head
```

Is there something I have missed?
