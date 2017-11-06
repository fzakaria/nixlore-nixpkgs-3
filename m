From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current ghc (8.0.2) has lots of missing packages.
Date: Mon, 06 Nov 2017 16:29:09 +0000
Message-ID: <31306.c342203862@nixpkgs.nixlore.dev>
In-Reply-To: <31306@nixpkgs.nixlore.dev>
References: <31306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31306#issuecomment-342203862
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a nix problem at all. 

All the paths in the log are local paths which are obtained by using cabal with ghc directly rather than delegating package management to nix. 

Is #30948 the actual problem you are having?
