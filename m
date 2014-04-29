From: "bergmark" <bergmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-fay haskell-fayBase
Date: Tue, 29 Apr 2014 04:24:04 +0000
Message-ID: <2294.c41640584@nixpkgs.nixlore.dev>
In-Reply-To: <2294@nixpkgs.nixlore.dev>
References: <2294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2294#issuecomment-41640584
X-GitHub-Login: bergmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you mean by "configure time". It needs to be passed when you invoke the fay executable, `fay --base-path /foo/cabal/share/fay-base Hello.hs` where that path points to the share directory of fay-base where `src/Prelude.hs` and friends are located.
