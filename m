From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-packages: ghc-syb-utils tests failing
Date: Sun, 18 Jun 2017 11:18:18 +0000
Message-ID: <26689.c309271315@nixpkgs.nixlore.dev>
In-Reply-To: <26689@nixpkgs.nixlore.dev>
References: <26689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26689#issuecomment-309271315
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem with the upstream package (it failed to include that file), and has already been fixed in the 0.2.3.2 release; so once the haskell package set is updated this will go away.

I think @peti is producing an updated package set for 17.03 right now, but perhaps there will be an update to unstable before long.  In the meantime you could override `doCheck`.
