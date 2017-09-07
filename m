From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add MAINTAINERS file + associated policy / tools
Date: Thu, 07 Sep 2017 11:16:40 +0000
Message-ID: <13602.c327770089@nixpkgs.nixlore.dev>
In-Reply-To: <13602@nixpkgs.nixlore.dev>
References: <13602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13602#issuecomment-327770089
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As to the next actionable things:

* @vcunat pointed out that CODEOWNERS allows us to [*require* review from owners](https://help.github.com/articles/enabling-required-reviews-for-pull-requests/). Enabling this might be a good idea, since it fixes the current anarchic situation where any of a few dozen committers can change anything, including core components.

* If we use `CODEOWNERS` for mandatory reviews (rather than as a mentionbot replacement) then we should document this policy somewhere.

* @aszlig expressed some interest in writing a bot to use meta.maintainers for finding reviewers, though I don't think he's working on it at the moment.
