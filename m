From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpilight: fix build error
Date: Mon, 24 Jun 2019 23:39:50 +0000
Message-ID: <63670.c505221072@nixpkgs.nixlore.dev>
In-Reply-To: <63670@nixpkgs.nixlore.dev>
References: <63670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63670#issuecomment-505221072
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch is probably a better long-term solution yeah, though if I knew there was going to be a release made a few days ago I would've just submitted a change upstream to make it the default value of `POST_INSTALL` or something that could be easily overridden.

Alternatively, [do what arch does and ignore the Makefile entirely](https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/acpilight#n22)? It doesn't really do much.
