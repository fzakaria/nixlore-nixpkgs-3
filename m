From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: fix doc-view-mode; add support for acl, gpm and aspell (flyspell-mode)
Date: Tue, 26 May 2015 07:13:30 +0000
Message-ID: <7892.c105421347@nixpkgs.nixlore.dev>
In-Reply-To: <7892@nixpkgs.nixlore.dev>
References: <7892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7892#issuecomment-105421347
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I still bother with `emacsPackages` or with `emacsPackagesNg`?
I guess I'll wait with that, untill your work on melpa has landed. Emacs isn't a heavy-weight rebuild and has few referrers, so the impact of an .override should be managable anyways.
