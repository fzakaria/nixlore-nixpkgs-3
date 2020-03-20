From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages wrapper does not work with ghc-8.10.1
Date: Fri, 20 Mar 2020 19:50:21 +0000
Message-ID: <79441.c601882688@nixpkgs.nixlore.dev>
In-Reply-To: <79441@nixpkgs.nixlore.dev>
References: <79441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79441#issuecomment-601882688
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.haskell.org/ghc/ghc/issues/13945 may or may not be relevant. The bug is supposed to be fixed since ghc-8.2.x, but the error messages look exactly like the one we are getting.
