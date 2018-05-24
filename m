From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prefix haskell package name with "haskell-"
Date: Thu, 24 May 2018 20:34:43 +0000
Message-ID: <41029.c391850581@nixpkgs.nixlore.dev>
In-Reply-To: <41029@nixpkgs.nixlore.dev>
References: <41029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41029#issuecomment-391850581
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s interesting how many different ways package managers name them. Here are all packages for the containers module:

https://repology.org/metapackage/haskell:containers/versions

- Ports uses hs-
- Lots of Linux users use ghc- including guix
- Others use Haskell-

It doesn’t rreally matter which one we use just that there’s a way to differentiate between haskell and nonhaskell packages.
