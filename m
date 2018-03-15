From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcWithPackages: Wrap haddock with GHC lib dir
Date: Thu, 15 Mar 2018 18:35:46 +0000
Message-ID: <37132.r104329556@nixpkgs.nixlore.dev>
In-Reply-To: <37132@nixpkgs.nixlore.dev>
References: <37132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37132#pullrequestreview-104329556
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change looks good to me. Did you (or the person who reported this problem originally) test whether this fix actually solves the problem?

An alternative suggestion would be to try and use the `haskellPackages.haddock` program rather than the one bundled with `ghc`, because that tool should work automatically due to the patches we apply to `ghc-paths`.

Reviewed-by: peti <peti@users.noreply.github.com>
