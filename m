From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Separate derivation for haskell tests?
Date: Wed, 19 Aug 2015 21:45:24 +0000
Message-ID: <9281.c132798204@nixpkgs.nixlore.dev>
In-Reply-To: <9281@nixpkgs.nixlore.dev>
References: <9281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9281#issuecomment-132798204
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs I think tests can be installed along with the package, in which case we can just run them.  The sdist unpacking may not be necessary, but it would cover cases where the tests refer to data files and such.
