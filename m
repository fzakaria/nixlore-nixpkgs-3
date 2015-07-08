From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-modules: fix naming: "_" -> "-"
Date: Wed, 08 Jul 2015 20:39:01 +0000
Message-ID: <8705.c119725076@nixpkgs.nixlore.dev>
In-Reply-To: <8705@nixpkgs.nixlore.dev>
References: <8705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8705#issuecomment-119725076
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ts468. One thing that I think we should talk about is that the underscore
is actually part of the package name in each of these cases. What is the
drive for using dashes instead?

Eric

On Wed, Jul 8, 2015 at 1:26 PM, Eric Merritt ericbmerritt@gmail.com wrote:

> @ts468 I have no problem with that in general. I think I only used them
> for the packages I created because that was the style that was there
> already. @vbgl may have more insight.
> 
> On Wed, Jul 8, 2015 at 6:43 AM, ts468 notifications@github.com wrote:
> 
> > Hi, I'm trying to unify the naming of ocam-modules. As far as I
> > understand, no underscores should be used.
> > 
> > @ericbmerritt https://github.com/ericbmerritt, @vbgl
> > https://github.com/vbgl, I think a few of your packages are affected.
> > Could you please comment on the suggested PR? Many thanks!
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/8705#issuecomment-119583025.
