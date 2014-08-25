From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc742 network
Date: Mon, 25 Aug 2014 09:39:03 +0000
Message-ID: <3770.c53245304@nixpkgs.nixlore.dev>
In-Reply-To: <3770@nixpkgs.nixlore.dev>
References: <3770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3770#issuecomment-53245304
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll commit a fix that remedies that build error with a local override. Replacing the version of `network` in the entire GHC 7.4.2 package set seems a wee bit intrusive; I'm worried that this change would break a lot of modern packages in that set.

Anyway, why do you use the old cabal-install in the first place? `haskellPackages_ghc742.cabalInstall`, which is `cabal-install-1.20.0.3`, builds fine?
