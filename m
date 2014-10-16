From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal builder and ghcWithPackages can't be mixed
Date: Thu, 16 Oct 2014 23:15:00 +0000
Message-ID: <4560.c59445500@nixpkgs.nixlore.dev>
In-Reply-To: <4560@nixpkgs.nixlore.dev>
References: <4560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4560#issuecomment-59445500
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, no, my bad, the PATH prefix suffers from the same problem, crap still gets picked up, I just temporarily removed Haskell stuff from my user setup while doing this.

So perhaps ghcWithPackages should not go out and look at user/global DBs at all.
