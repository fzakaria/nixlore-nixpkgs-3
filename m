From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add haskell package: parsek
Date: Mon, 17 Nov 2014 17:20:33 +0000
Message-ID: <5012.c63340084@nixpkgs.nixlore.dev>
In-Reply-To: <5012@nixpkgs.nixlore.dev>
References: <5012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5012#issuecomment-63340084
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the license on `parsek` correct? The source tarball we're pulling in is under GPL2, not GPL3.

Also unless the package itself starts to say GPL-2 (or GPL-3 if you're changing) in the cabal file, `cabal2nix` will just clobber this manual change on next release.

Looks good to me otherwise.
