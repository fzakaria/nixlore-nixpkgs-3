From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing cabal2nix 2.4 via nix-env fails on running doctests
Date: Sat, 19 Aug 2017 23:24:03 +0000
Message-ID: <28403.c323553394@nixpkgs.nixlore.dev>
In-Reply-To: <28403@nixpkgs.nixlore.dev>
References: <28403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28403#issuecomment-323553394
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed issue. I checked out version e619ace733 but I am not able to reproduce. My derivation hash is different to yours. Do you have some custom nixpkgs configuration? Maybe some Haskell overrides?
