From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drush: add expression
Date: Thu, 05 Dec 2013 05:26:08 +0000
Message-ID: <1328.c29872533@nixpkgs.nixlore.dev>
In-Reply-To: <1328@nixpkgs.nixlore.dev>
References: <1328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1328#issuecomment-29872533
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Excerpts from Michael Raskin's message of 2013-12-05 04:54:51 +0000:
> 
> > I wonder if this is the first package I have seen with meta right
> > after the name in the beginning of the expression
> 
> Might be the first. I think it's better this way, as when you're
> glancing at an expression, this is information you will want to know.
> However, I generally like to stick with convention.

I agree with that but I already have a habit to scroll down…

So I wonder whether it is a good idea to establish a new global
convention (and gradually migrate to it): meta should be as high as 
resonable in the expression file? (Cc-ing nix-dev)

Benefit: new users see some human-readable description immediately after
opening an arbitrary package file (in the long term, experienced users
have to scroll less to see the description and maintainers…).

Long-term drawbacks: I see none, what do I miss.

Short-term drawbacks: most packages now put meta in the end.
