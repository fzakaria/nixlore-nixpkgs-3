From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perhaps ghcWithPackages should change the GHC.Paths module
Date: Mon, 17 Dec 2012 08:19:06 +0000
Message-ID: <213.c11433426@nixpkgs.nixlore.dev>
In-Reply-To: <213@nixpkgs.nixlore.dev>
References: <213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213#issuecomment-11433426
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it a bit more, the most realistic near-term option is just to create wrapper scripts for all nix-built executables using the GHC API, right? That doesn't really help for doctests though, as those are usually invoked by cabal test.
