From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: CF-855.17 is broken
Date: Fri, 11 Sep 2015 07:33:56 +0000
Message-ID: <9674.c139473719@nixpkgs.nixlore.dev>
In-Reply-To: <9674@nixpkgs.nixlore.dev>
References: <9674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9674#issuecomment-139473719
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is really bad for Haskell users on Darwin. `cabal2nix` won't build because of `CF`, and neither will `stack`. It would be great if someone with access to a Mac could take a look at http://hydra.nixos.org/build/25570197 and fix that. @cstrahan, @jwiegley, or @copumpkin maybe?
