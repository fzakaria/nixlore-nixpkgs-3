From: "freckletonj" <freckletonj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf depends on shared-mime-info
Date: Fri, 09 Jul 2021 01:45:29 +0000
Message-ID: <39493.c876851537@nixpkgs.nixlore.dev>
In-Reply-To: <39493@nixpkgs.nixlore.dev>
References: <39493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39493#issuecomment-876851537
X-GitHub-Login: freckletonj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I'm back again!

I eventually installed emacs via Nix, that seems to have solved this.

I'm back again because nixpkgs was breaking some things (unrelated issues), and I decided to build emacs manually. Now, I've found if I `unset XDG_DATA_DIRS`, this error goes away. How do I _solve_ this though? I've built emacs 27.2, and it works just fine outside of a nix-shell. I'm on Debian Buster.
