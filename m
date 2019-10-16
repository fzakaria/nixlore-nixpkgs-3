From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coc: init at 19.02.2019
Date: Wed, 16 Oct 2019 12:29:51 +0000
Message-ID: <56091.c542676220@nixpkgs.nixlore.dev>
In-Reply-To: <56091@nixpkgs.nixlore.dev>
References: <56091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56091#issuecomment-542676220
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`coc-nvim` works fine for me. I configure it as part of my neovim package https://github.com/rvolosatovs/infrastructure/blob/8b68427ff259299b94838aa89a2d1036f6d1e099/nixpkgs/neovim/config.nix#L81-L113

Regarding plugins it seems that some of them work and some don't(https://github.com/rvolosatovs/infrastructure/blob/8b68427ff259299b94838aa89a2d1036f6d1e099/nixpkgs/neovim/default.nix#L10-L15), but I honestly don't use them, as `coc` does everything I need it already. In case the plugins don't work for you when added declaratively I suppose you could just manage them impurely.
