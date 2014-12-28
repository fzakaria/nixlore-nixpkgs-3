From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Add support for GHCJS
Date: Sun, 28 Dec 2014 03:16:55 +0000
Message-ID: <5463.c68197052@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463#issuecomment-68197052
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think pulling in the same version of ghcjs-dom for both ghc and ghcjs is pretty important.  It would definitely impact my work to have different versions, as I do a lot of testing and routine dev work in ghc, but deploy with ghcjs.
