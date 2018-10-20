From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to propagate some binaries in haskell (bug ?)
Date: Sat, 20 Oct 2018 14:59:19 +0000
Message-ID: <47862.c431588962@nixpkgs.nixlore.dev>
In-Reply-To: <47862@nixpkgs.nixlore.dev>
References: <47862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47862#issuecomment-431588962
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I read in the doc, the overlay on haskell works for all versions of compilers, on the contrary to 
`haskell.packages.ghc843`. I had tested before but added a trace to make sure and the override is picked up since I can see the trace call print sthg. Thanks for helping :)
