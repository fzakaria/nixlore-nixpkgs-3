From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor vim plugins: provide a function which can be used to install
Date: Sun, 07 Jul 2013 13:24:22 +0000
Message-ID: <698.c20570661@nixpkgs.nixlore.dev>
In-Reply-To: <698@nixpkgs.nixlore.dev>
References: <698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/698#issuecomment-20570661
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excerpts from Rok Garbas's message of Sun Jul 07 14:41:05 +0200 2013:

> but doesn't VAM already does this?
> That's why I say we should use the sources of VAM to generate vim plugin
> descriptions for nixpkgs - but then there are that many that I'm not
> sure we should contribute them all to nixpkgs - maybe to
> nixpkgs-vim-overlay instead.

The true fix is to start providing a server which serves nix expressions
on the fly, the same problem happens for ruby, python, java, perl and
whatnot.
I don't think we want 50.000 ruby descriptions in nixpkgs (ev 100 of
them are used more often and the rest may never be used at all)

Because VAM already does it the nix expression documents exactly that :)
