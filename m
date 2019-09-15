From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimplugin-unison-syntax: init at 1.0M1c
Date: Sun, 15 Sep 2019 00:59:11 +0000
Message-ID: <67229.c531525339@nixpkgs.nixlore.dev>
In-Reply-To: <67229@nixpkgs.nixlore.dev>
References: <67229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67229#issuecomment-531525339
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > The manual on vim says you should add a new plugin like this
> > > 
> > > * https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs
> > 
> > 
> > OK, i'll read that and see if it's applicable here.
> > Sorry for the delay, i completely forgot i'd created this PR :)
> 
> Ah I remember why i did it this way!
> 
> I wanted the nix package name to be different than the git repo name, since the repo isn't holding just a vim plugin, but rather the "plugin" (really, just syntax-related files) is a small bit inside the repo.

...also, the fetch doesn't need the repo submodules, for instance.
