From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod 4.0.2 or 4.1.3 not working within emacs (errors with vim)
Date: Mon, 07 Jul 2014 20:57:32 +0000
Message-ID: <3146.c48239842@nixpkgs.nixlore.dev>
In-Reply-To: <3146@nixpkgs.nixlore.dev>
References: <3146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3146#issuecomment-48239842
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vim error is due to an incompatibility between `ghcmod-vim` and the latest version of `vimproc`.
