From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove runtime dependency on gcc from ghc
Date: Sat, 09 Mar 2013 00:26:20 +0000
Message-ID: <311.c14653922@nixpkgs.nixlore.dev>
In-Reply-To: <311@nixpkgs.nixlore.dev>
References: <311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311#issuecomment-14653922
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this, though if ghc is eventually made to depend on llvm when building the wrapper as suggested in #312 it might be nice to do the same for gcc (and remove the hard-coded gcc dependency in the unwrapped ghc)
