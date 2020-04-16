From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 16 Apr 2020 16:43:44 +0000
Message-ID: <76653.c614766026@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-614766026
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> > > > > @alexarice Are you still working on this? I'd like to help.
> > > > 
> > > > 
> > > > I am working on this in the sense that I am waiting for something to happen. To my knowledge only the standard library has released a version for 2.6.1. I don't know if this is a blocker for the pull request
> > > 
> > > 
> > > How about reverting to 2.6.0 for the time being?
> > 
> > 
> > Probably buried in the discussion above but this has the problem of not having the flag to set ghc path
> 
> Ah yes. Github hid them for some reason.
> 
> Since `Agda` is itself built as a Haskell package, why can't we reuse the same GHC that was used for building `Agda`? And if people want a different one in some cases, they'll have to override the GHC in there? (Not sure this makes much sense, just an idea)

Agda searches the path for ghc and this was only made overridable since 2.6.1
