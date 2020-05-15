From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: os-prober: test uses import-from-derivation
Date: Fri, 15 May 2020 18:27:56 +0000
Message-ID: <87679.c629411812@nixpkgs.nixlore.dev>
In-Reply-To: <87679@nixpkgs.nixlore.dev>
References: <87679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87679#issuecomment-629411812
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, the debian image already does ifd

https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/build-support/vm/default.nix#L737

which is not that surprising now that I think of it.

I use this test as a maintainer of os-prober, so I'd like to keep it, but I guess it needs to be skipped by hydra.
