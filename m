From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-mtl-2.2.1 doesn't build
Date: Thu, 21 Aug 2014 13:03:11 +0000
Message-ID: <3708.c52916203@nixpkgs.nixlore.dev>
In-Reply-To: <3708@nixpkgs.nixlore.dev>
References: <3708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3708#issuecomment-52916203
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have it in the package database because we use it when building with ghc 7.9.x. Also, older versions of GHC _can_ build it because they don't have transformers as a core package.
