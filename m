From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitiles: init
Date: Mon, 16 Dec 2019 15:12:24 +0000
Message-ID: <74862.c566102454@nixpkgs.nixlore.dev>
In-Reply-To: <74862@nixpkgs.nixlore.dev>
References: <74862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74862#issuecomment-566102454
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am just an annoying literalist: `fetchFromGitiles` says it accepts
> arguments similar to `fetchgit`, and the latter says it prefers full
> `refs/tags/` form so I wonder whether Gitiles fully supports the full
> form.

It does support it, but I still don't want to use it here, because
whatever fetchgit says, refs/tags/ is not the norm in NixOS.  Either
there should be a treewide change to refs/tags/, or the documentation
should be changed, and both of those things are out of scope for this
PR.

The documentation shouldn't say something different to what actual
practice is.
