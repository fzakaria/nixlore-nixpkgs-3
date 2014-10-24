From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Fri, 24 Oct 2014 15:13:43 +0000
Message-ID: <2689.c60400965@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60400965
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu the Paths_haddock.hs has the right version:

https://gist.github.com/puffnfresh/498819915e1408a22ab1

I'm still waiting for the haddock binary to be generated but I doubt it's going to have a problem - especially since building locally in a pure environment has worked for a lot of people.

I'm very confident the problem is on the Hydra side.
