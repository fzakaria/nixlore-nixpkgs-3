From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: turn filetype and syntax before sourcing the plugins
Date: Tue, 13 Aug 2019 19:01:40 +0000
Message-ID: <66536.c520965522@nixpkgs.nixlore.dev>
In-Reply-To: <66536@nixpkgs.nixlore.dev>
References: <66536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66536#issuecomment-520965522
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I wonder what other plugin managers do. If they also don't set `filetype on`, how is it plugins like vim-terraform don't fail for them?
> 
> I'm not sure actually, that's a good question. We could take this discussion on a separate issue and look deeper into plugins. Maybe junegunn could chime in here as well.

Right, I'm fine with merging this for now if it fixes the immediate build failure :+1:. Anything else can be done as a followup.

> Please Take Another Look :)

Good to go :)
