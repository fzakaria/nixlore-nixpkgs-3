From: "joefiorini" <joefiorini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Wed, 24 Sep 2014 01:27:59 +0000
Message-ID: <2689.c56613877@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-56613877
X-GitHub-Login: joefiorini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: working for me on 10.10 DP8. The only way I could get it to work, though, was to extract the archive I downloaded from the above link, then ran `./configure --prefix=$(pwd)/built` and `make install`. This will install to a folder called "built" in the current directory. Once that's done you'll have a haddock binary you can copy into nix.
