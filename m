From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Emacs now can access all NixOS info files
Date: Wed, 15 Jul 2015 10:50:29 +0000
Message-ID: <8519.c121574243@nixpkgs.nixlore.dev>
In-Reply-To: <8519@nixpkgs.nixlore.dev>
References: <8519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8519#issuecomment-121574243
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not happy with this patch because it doesn't work for the `info` command. I have code in my `~/.bashrc` that computes a proper `$INFOPATH` environment so that _both_ `info` and `emacs` can find the installed info pages. IMHO, that solution is much nicer than adding Emacs-specific code that other consumers of info pages don't benefit from.
