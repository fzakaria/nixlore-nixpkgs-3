From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Pill 8.1 fails with "ar: Command not found"
Date: Thu, 22 Aug 2019 11:15:47 +0000
Message-ID: <35572.c523861445@nixpkgs.nixlore.dev>
In-Reply-To: <35572@nixpkgs.nixlore.dev>
References: <35572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35572#issuecomment-523861445
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vitiral I run into the same issue when doing a `cabal v1-install --dependencies-only` on WSL and your solution to install the Nix package `binutils.bintools` fixed it.
