From: "wanggang1" <wanggang1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.cabal-helper build failed on current master
Date: Tue, 23 Jan 2018 01:56:55 +0000
Message-ID: <32969.c359644324@nixpkgs.nixlore.dev>
In-Reply-To: <32969@nixpkgs.nixlore.dev>
References: <32969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32969#issuecomment-359644324
X-GitHub-Login: wanggang1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion We config our development environment with ~/.nixpkgs, not using NixOS.  So by just adding channel nixos-unstable, it could not pick up cabal-helper-0.8.0.0, here is our ~/.nixpkgs/config.nix file and errors when run nix-env -iA nixpkgs.haskellEnv, https://gist.github.com/wanggang1/7267f31fb3591b469bcbd1f2990a9a4f.  Should we config our environment in a different way so we could uses channel nixos-unstable?  Thanks for help!
