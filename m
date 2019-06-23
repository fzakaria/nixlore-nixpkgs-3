From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.brittany fails to build
Date: Sun, 23 Jun 2019 23:09:54 +0000
Message-ID: <54534.c504795869@nixpkgs.nixlore.dev>
In-Reply-To: <54534@nixpkgs.nixlore.dev>
References: <54534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54534#issuecomment-504795869
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed [a fix](https://github.com/NixOS/nixpkgs/commit/1cfa5edf5a138136cf2cb04156957d8b315074e1) to haskell-updates which fixes the build. The working build should be available soon in the unstable channels (after haskell-updates has been merged to master and the hydra evaluation succeeded).
