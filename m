From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: fix doc-view-mode; add support for acl, gpm and aspell (flyspell-mode)
Date: Sun, 07 Jun 2015 11:08:41 +0000
Message-ID: <7892.c109738023@nixpkgs.nixlore.dev>
In-Reply-To: <7892@nixpkgs.nixlore.dev>
References: <7892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7892#issuecomment-109738023
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After checking some more, I think we can drop everything except a621a5f5298ecc62b8ffaa25952e3279f2a943fc here. `aspell` & `ghostscript` can be made available by `emacsWithPackages [ aspell ghostscript ]`.
