From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdftk: reinit at 3.0.8
Date: Thu, 12 Dec 2019 23:44:36 +0000
Message-ID: <75534.c565237424@nixpkgs.nixlore.dev>
In-Reply-To: <75534@nixpkgs.nixlore.dev>
References: <75534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75534#issuecomment-565237424
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've added a copy as pdftk-legacy, maybe after the next release that can be removed.

>  Yes, and it could also be made `loPrio` (which is redundant but signals our low desire for its continued use).
> 

I've added the lowPrio () wrapping
> > I've fixed the gradle call so it's not as scary now.
> 
> Have you updated the output hash, though?

That is not needed, because those comments have no effect on the output jar.
> 
> (also, @grahamc is it even possible to start detecting this on ofBorg? first build left something with the old outputHash in the store, so the new build succeeded)

Good point, also maybe now I'm breaking auto-updates via bot with this pattern?
