From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relax code style checks in python testing driver's testScripts's
Date: Fri, 28 Aug 2020 18:24:56 +0000
Message-ID: <72964.c683042218@nixpkgs.nixlore.dev>
In-Reply-To: <72964@nixpkgs.nixlore.dev>
References: <72964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-683042218
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved over from https://github.com/NixOS/nixpkgs/pull/96396#issuecomment-682965857:

> @Ma27:
> > I don't really see how this is related to removing a piece of code unused in nixpkgs, and announced to be removed half a year ago.

> Well, there are people who also use one of the test frameworks for their own stuff and dislike this "feature" ;-)

You mean, it would be desirable to disable the linter without showing a warning for tests outside nixpkgs, that use the testing framework as a "library"? Or is it only the line lengths parts of the linter that are annoying?

I think having some sort of linting (probably not as strict as now) at least for everything in nixpkgs is desirable.
