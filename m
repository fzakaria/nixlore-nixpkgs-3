From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimplugin-unison-syntax: init at 1.0M1c
Date: Sun, 15 Sep 2019 01:06:10 +0000
Message-ID: <67229.c531525640@nixpkgs.nixlore.dev>
In-Reply-To: <67229@nixpkgs.nixlore.dev>
References: <67229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67229#issuecomment-531525640
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > The manual on vim says you should add a new plugin like this
> > > > 
> > > > * https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs
> > > 
> > > 
> > > OK, i'll read that and see if it's applicable here.
> > > Sorry for the delay, i completely forgot i'd created this PR :)
> > 
> > 
> > Ah I remember why i did it this way!
> > I wanted the nix package name to be different than the git repo name, since the repo isn't holding just a vim plugin, but rather the "plugin" (really, just syntax-related files) is a small bit inside the repo.
> 
> ...also, the fetch doesn't need the repo submodules, for instance.

...oh yeah, and it's meant to be pinned to particular repo versions.
Given all of this, @worldofpeace let me know if you still want me to follow those instructions.  The end result will probably look very similar, since all the relevant data (git sha, overriding submodule fetch, preInstall step, etc) will all still be present in `overrides.nix`.

Let me know!
