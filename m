From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.ghc-mod is broken
Date: Tue, 13 Mar 2018 07:19:06 +0000
Message-ID: <36604.c372569697@nixpkgs.nixlore.dev>
In-Reply-To: <36604@nixpkgs.nixlore.dev>
References: <36604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36604#issuecomment-372569697
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose the correct solution would be to raise the upper bound limits of the dependency versions upstream: 

"As for the over-restrictive bounds I'd be happy to merge a PR that just bumps the related dependencies if you tested that everything builds and works with them."

https://github.com/DanielG/ghc-mod/pull/928#issuecomment-368343343
