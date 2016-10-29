From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.wai-app-file-cgi: fix build
Date: Sat, 29 Oct 2016 16:46:27 +0000
Message-ID: <19946.c257102153@nixpkgs.nixlore.dev>
In-Reply-To: <19946@nixpkgs.nixlore.dev>
References: <19946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19946#issuecomment-257102153
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Thanks! I didn't realize that nixpkgs already had other versions of those Cabal packages built-in. Is there a place I can find more information about which versions get pulled into nixpkgs? I realize now that `nix-env -f "<nixpkgs>" -qaP -A haskellPackages` would've helped here, but is there any documentation on how the Nix Haskell infrastructure decides which versions of Haskell packages to pull in? I linked to [this presentation](http://cryp.to/nixcon-2015-slides.pdf) earlier, but I'm not sure how up-to-date that is.
