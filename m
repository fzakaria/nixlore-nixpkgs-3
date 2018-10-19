From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to propagate some binaries in haskell (bug ?)
Date: Fri, 19 Oct 2018 20:45:14 +0000
Message-ID: <47862.c431493719@nixpkgs.nixlore.dev>
In-Reply-To: <47862@nixpkgs.nixlore.dev>
References: <47862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47862#issuecomment-431493719
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the overlay should be on haskell.packages.ghc843 not haskell. Try adding a trace to your overrideCabal to make sure it is being run.
