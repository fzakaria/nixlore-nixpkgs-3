From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: fix doc-view-mode; add support for acl, gpm and aspell (flyspell-mode)
Date: Sun, 07 Jun 2015 18:39:24 +0000
Message-ID: <7892.c109787629@nixpkgs.nixlore.dev>
In-Reply-To: <7892@nixpkgs.nixlore.dev>
References: <7892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7892#issuecomment-109787629
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, `emacsWithPackages` can already set `exec-path`. Got confused by `emacsPackages` and emacsPackagesNg`, when @ttuegel mentioned it.

That's pretty cool, but it needs to be more accessible. Especially for packages that support built-in stuff like `aspell` -> `flyspell` and `ghostscript` -> `doc-view`.
