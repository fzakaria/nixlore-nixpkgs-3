From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: structured-haskell-mode-1.0.20 fails to build
Date: Fri, 07 Aug 2015 13:54:49 +0000
Message-ID: <9092.c128705069@nixpkgs.nixlore.dev>
In-Reply-To: <9092@nixpkgs.nixlore.dev>
References: <9092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9092#issuecomment-128705069
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, there is no good way for `structured-haskell-mode` to express a dependency on an elisp package. If we can fix the build in Nixpkgs, then it would probably be best to update `cabal2nix` accordingly, or to add an override to `pkgs/development/haskell-modules/configuration-common.nix`.
