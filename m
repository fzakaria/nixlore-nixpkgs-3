From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghc.841 is ghc 8.4.0
Date: Thu, 15 Mar 2018 11:21:36 +0000
Message-ID: <37026.c373343481@nixpkgs.nixlore.dev>
In-Reply-To: <37026@nixpkgs.nixlore.dev>
References: <37026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37026#issuecomment-373343481
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In what way having 840 or 841rcX would reduce the confusion?

Having `840` would, IMHO, reduce the confusion because
1. It is clear that `840` is packaged. If you're looking for `840` explicitly but only see `841` you might not realize that the package you're looking for is actually there.
1. It is clear that `841` is _not_ packaged. If you're looking for `841` explicitly but only see `840` you avoid trying to figure out why you `841` compiler behaves like `840`.

Those are the two points I made above, let me know if you think they don't make sense. Regarding `841rcX`, at least the name tells you it's a release candidate and not the Real Thing.


I think there's a lot of room for personal opinions here, so I'm closing. Would be good to have a notice somewhere to warn people trying to use the un-released compiler. Not sure what a good place would be.
