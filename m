From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: turn filetype and syntax before sourcing the plugins
Date: Mon, 12 Aug 2019 22:41:59 +0000
Message-ID: <66536.c520621654@nixpkgs.nixlore.dev>
In-Reply-To: <66536@nixpkgs.nixlore.dev>
References: <66536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66536#issuecomment-520621654
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you missed my point; On the contrary, I missed that we already set `filetype on`. Not sure why we do that, not really our place to change the defaults. But since we already do...

But then there's still justinmk's point in https://github.com/neovim/neovim/pull/6596#issuecomment-297459887 that this may interfere with plugin managers. So your new solution is probably better. Not sure why plugin managers do the `filetype off`/`filetype on` dance in the first place though.
