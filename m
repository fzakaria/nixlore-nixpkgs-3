From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Sun, 06 Dec 2015 19:04:02 +0000
Message-ID: <11503.c162337249@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-162337249
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> merge emacsPackages into emacsPackagesNg?

Yes, we should really do this. I would also go one step further and convert the `trivialBuild`s into `melpaBuild`s so they can integrate with `package.el`, but this can be done after the initial migration.

>  I think I'll have the ELPA packages ready today. The MELPA packages will take a bit longer; I need to make a PR upstream to correct some bugs I found in the MELPA recipes.

Very exciting! Thanks for all the work you've put into this @ttuegel!
