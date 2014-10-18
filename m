From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod don't recognizes local imports
Date: Sat, 18 Oct 2014 21:49:38 +0000
Message-ID: <4584.c59630870@nixpkgs.nixlore.dev>
In-Reply-To: <4584@nixpkgs.nixlore.dev>
References: <4584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4584#issuecomment-59630870
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the `-g` thing is a ghc-mod bug rather than ours: I can't get any expected behaviour (i.e. not an error like in OP) even if trying to pass `-g` manually (as the wrapper does anyway) even though running just `--help` on the unwrapped binary suggests that I should be able to.
