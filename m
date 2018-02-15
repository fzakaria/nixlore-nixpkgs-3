From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: radeon icd and libvulkan_radeon not in the drivers derivation
Date: Thu, 15 Feb 2018 16:48:52 +0000
Message-ID: <35010.c365988756@nixpkgs.nixlore.dev>
In-Reply-To: <35010@nixpkgs.nixlore.dev>
References: <35010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35010#issuecomment-365988756
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `PKGBUILD` for arch linux is very similar to the Nix derivaiton... and that does expose `libvulkan_radeon`:

https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/mesa

Is `enableRadv`  set to `false` somewhere implicitly in `nixpkgs`?
