From: "typedfern" <typedfern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pfstools cannot import pictures in RAW format
Date: Tue, 07 May 2019 06:58:23 +0000
Message-ID: <60841.c489955386@nixpkgs.nixlore.dev>
In-Reply-To: <60841@nixpkgs.nixlore.dev>
References: <60841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60841#issuecomment-489955386
X-GitHub-Login: typedfern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @typedfern,
> I pushed a fix to my repo ([juliendehos@d4e7deb](https://github.com/juliendehos/nixpkgs/commit/d4e7deb13b33660dae56b89b8dca8cec6c57a62c)) but I have no image for testing it.
> Can you try it (`nix-env -iA pfstools -f https://github.com/juliendehos/nixpkgs/tarball/pfstools`) and tell me if it works ?

Tried it - successfully compiled and installed the (previously missing) pfsinppm command, ran it with my pictures, and worked - seems to be fixed.
