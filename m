From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Sun, 20 Dec 2015 17:13:01 +0000
Message-ID: <11503.c166135869@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-166135869
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Controversial suggestion: old expressions that do not have a maintainer should just be removed in favor of the up-to-date expressions. Thoughts?

Doesn't seem that controversial, if there's no listed maintainer we can't do much to contact them. I suppose we could `git blame` the expressions and ping the oldest committer. We could also post to nix-dev about our intentions (that's not a bad idea anyway to announce the newly improved emacs ecosystem!). But in general, I support removing outdated expressions with no listed maintainer.
