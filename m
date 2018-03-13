From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.ghc-mod is broken
Date: Tue, 13 Mar 2018 20:08:15 +0000
Message-ID: <36604.c372801164@nixpkgs.nixlore.dev>
In-Reply-To: <36604@nixpkgs.nixlore.dev>
References: <36604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36604#issuecomment-372801164
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, those problems are harder to fix. Note that `master` is based on GHC 8.2.x (while release-17.09 still uses GHC 8.0.x), and it appears that `ghc-mod` does not support that newer compiler. I might be wrong, of course, but that's what it looks like. IMHO, those build failures have to be fixed upstream.
