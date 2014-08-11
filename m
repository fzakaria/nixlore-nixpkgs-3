From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: extraLibraries behaves really strangely depending on number of elements
Date: Mon, 11 Aug 2014 00:42:51 +0000
Message-ID: <3531.c51732893@nixpkgs.nixlore.dev>
In-Reply-To: <3531@nixpkgs.nixlore.dev>
References: <3531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3531#issuecomment-51732893
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, apparently that's not the case, something even sketchier is going on here. If I set `extraLibraries = [ gsl blas ];` then we're back to Setup complaining about missing `gsl`.
