From: "drvink" <drvink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.idris: fix build on ghc-8.0.1
Date: Sun, 11 Sep 2016 05:40:08 +0000
Message-ID: <18309.c246163225@nixpkgs.nixlore.dev>
In-Reply-To: <18309@nixpkgs.nixlore.dev>
References: <18309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18309#issuecomment-246163225
X-GitHub-Login: drvink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making the fix. I just haven't had the spare cycles to try to determine if things break under a non-Nix setup (building all the dependencies for Idris through Cabal takes quite a while).
