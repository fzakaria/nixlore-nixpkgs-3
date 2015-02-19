From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In Haskell packages, nix-build succeeds but nix-shell then evaluating the build phases fails
Date: Thu, 19 Feb 2015 21:53:15 +0000
Message-ID: <6401.c75146223@nixpkgs.nixlore.dev>
In-Reply-To: <6401@nixpkgs.nixlore.dev>
References: <6401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6401#issuecomment-75146223
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dtruss of the Setup executable during configure: https://gist.githubusercontent.com/anonymous/6c05a921005f9fa2223c/raw/c5405ea1b02c70a8f4d11979acc8381527e35cbf/-

as you can see, it not only has exceptions-0.6.1 in a package configuration, but also passes a nonexistent exceptions-0.6.1 directory to the linker.
