From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: turn filetype and syntax before sourcing the plugins
Date: Tue, 13 Aug 2019 15:49:26 +0000
Message-ID: <66536.c520892786@nixpkgs.nixlore.dev>
In-Reply-To: <66536@nixpkgs.nixlore.dev>
References: <66536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66536#issuecomment-520892786
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't `afterPlugins` == `customRC`?

That's right. I removed it then.

> I wonder what other plugin managers do. If they also don't set `filetype on`, how is it plugins like vim-terraform don't fail for them?
> 

I'm not sure actually, that's a good question. We could take this discussion on a separate issue and look deeper into plugins. Maybe @junegunn could chime in here as well.

> > PTAL
> 
> I don't know that acronym.

Please Take Another Look :)
