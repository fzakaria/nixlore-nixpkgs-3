From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup.hs should not be compiled with the same pkgdb as the package itself
Date: Sat, 05 May 2018 02:46:30 +0000
Message-ID: <39646.c386773802@nixpkgs.nixlore.dev>
In-Reply-To: <39646@nixpkgs.nixlore.dev>
References: <39646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39646#issuecomment-386773802
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't even know how to achieve module caching without generating massive amounts of new derivations. Is there some precedence in nix for this somewhere?
