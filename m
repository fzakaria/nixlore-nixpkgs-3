From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal.mkDerivation shouldn't copy over dist/
Date: Sun, 29 Jun 2014 14:57:08 +0000
Message-ID: <3112.c47457053@nixpkgs.nixlore.dev>
In-Reply-To: <3112@nixpkgs.nixlore.dev>
References: <3112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3112#issuecomment-47457053
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I agree, but I feel that mkDerivation could be catching this (such as in PR #3113) to prevent such gotchas to begin with. It's open to discussion of course.
