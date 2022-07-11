From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Mon, 11 Jul 2022 06:42:47 +0000
Message-ID: <47684.c1180025500@nixpkgs.nixlore.dev>
In-Reply-To: <47684@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#issuecomment-1180025500
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, the flake mechanism should provide a better way to handle this by giving tools like `nix-env` a dedicated entry point into Nixpkgs.

It's ~4 years later and this can be discussed now.

`packages`' lack of nesting makes it unsuitable as a replacement for "pkgs", yet we don't have a place for functions that have `pkgs` in their closure.
