From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add final haskell library
Date: Sat, 31 Aug 2013 17:37:53 +0000
Message-ID: <889.c23610629@nixpkgs.nixlore.dev>
In-Reply-To: <889@nixpkgs.nixlore.dev>
References: <889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/889#issuecomment-23610629
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think final is not a package currently, just some helper variable used in the toplevel function of haskell-packages.nix.  I had to rename that helper variable to finalReturn, so I can add the new package that is really called final.
