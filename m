From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: fix doc-view-mode; add support for acl, gpm and aspell (flyspell-mode)
Date: Tue, 26 May 2015 12:58:38 +0000
Message-ID: <7892.c105517783@nixpkgs.nixlore.dev>
In-Reply-To: <7892@nixpkgs.nixlore.dev>
References: <7892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7892#issuecomment-105517783
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas I'm not sure what you mean about `emacsPackages` and `emacsPackagesNg`. This seems orthogonal to my MELPA work and that won't make it into the next release anyway, so this PR should go in one way or another. You were talking about separating out `site-lisp.el`, so I just wanted to let you know that we already have `emacsWithPackages` which does that.
