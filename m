From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor vim plugins: provide a function which can be used to install
Date: Sun, 30 Jun 2013 02:36:51 +0000
Message-ID: <698.c20241049@nixpkgs.nixlore.dev>
In-Reply-To: <698@nixpkgs.nixlore.dev>
References: <698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/698#issuecomment-20241049
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. I think the canonical representation of available vim plugins is http://www.vim.org/scripts/

I'd be happy to work on an automated process for this, but I'm not sure about dependency management. You have an addon manager https://github.com/MarcWeber/vim-addon-manager Is there a way for us to use this and how complete is it?

As far as whether it should be part of nixpkgs or an overlay -- we have python, ruby, node, haskell, etc. -- all available through nixpkgs. Yes, these are modules/libraries for actual development environments rather than simple applications. What do we do for emacs? What is an overlay?
