From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add haskell package: parsek
Date: Mon, 17 Nov 2014 13:28:29 +0000
Message-ID: <5012.c63304110@nixpkgs.nixlore.dev>
In-Reply-To: <5012@nixpkgs.nixlore.dev>
References: <5012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5012#issuecomment-63304110
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some comments:

I notice `parsek` is your own package: would it be possible for you to make a release with the version string in cabal file being more specific than `GPL` in the future? As you can tell it comes out quite ugly as `cabal2nix` can't tell which GPL version it is so it just inserts it verbatim. I think `GPL-2` string in the cabal file would work great.

You may also want to add yourself to `meta.maintainers`: this is the field for the expression maintainer rather than the package maintainer but you might want to be both ;). It certainly helps us to not drive up the number of packages without listed maintainer.

Lastly, a more standard commit message would look like `haskell-parsek: new package`.

I see no other things I could nitpick here although I have not tested the package.
