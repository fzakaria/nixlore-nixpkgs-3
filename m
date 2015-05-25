From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: fix doc-view-mode; add support for acl, gpm and aspell (flyspell-mode)
Date: Mon, 25 May 2015 21:00:45 +0000
Message-ID: <7892.c105313767@nixpkgs.nixlore.dev>
In-Reply-To: <7892@nixpkgs.nixlore.dev>
References: <7892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7892#issuecomment-105313767
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

optionally added aspell for flyspell-mode

a thing that would go well with those changes would be to separate out things that only need to update site-lisp, such that various overrides would result in minimal recompilation
