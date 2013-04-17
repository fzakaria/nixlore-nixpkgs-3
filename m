From: "Davorak" <Davorak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Addded support for ./doc, ./lib files, added (pre|post)Install support.
Date: Wed, 17 Apr 2013 00:06:03 +0000
Message-ID: <466.c16479578@nixpkgs.nixlore.dev>
In-Reply-To: <466@nixpkgs.nixlore.dev>
References: <466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466#issuecomment-16479578
X-GitHub-Login: Davorak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So in the commit below I create an outer wrapper and system link the documentation and lib folders. This keeps the installation command for ghc the same and prevents needing to rebuild haskell packages.

https://github.com/Davorak/nixpkgs/commit/c11972a7aecbe69372058fd5482358d0e9fdd292

However it seems like there should be a better way of doing outer-wrapper.nix, if you could take a look and offer improvements I would appreciate it.
