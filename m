From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc844.Diff: build failed
Date: Tue, 02 Jun 2020 00:35:11 +0000
Message-ID: <70961.c637198996@nixpkgs.nixlore.dev>
In-Reply-To: <70961@nixpkgs.nixlore.dev>
References: <70961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70961#issuecomment-637198996
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've moved past ghc844 (we're now currently on ghc883), so I don't think anyone is checking to make sure the packages from ghc844 still build.

Most people get these types of tools from the normal `haskellPackages`, so I will go ahead and close this.
