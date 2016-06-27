From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.semigroups missing build dependencies
Date: Mon, 27 Jun 2016 08:35:53 +0000
Message-ID: <16542.c228685177@nixpkgs.nixlore.dev>
In-Reply-To: <16542@nixpkgs.nixlore.dev>
References: <16542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16542#issuecomment-228685177
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to http://hackage.haskell.org/package/semigroups-0.18.2/semigroups.cabal, the package needs additional build inputs only on pre 8.x compilers.
