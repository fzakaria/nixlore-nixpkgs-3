From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins: wombat256 plugin wont build because the builder tries to unpack a .vim file
Date: Tue, 07 Jul 2015 23:32:10 +0000
Message-ID: <8694.c119373990@nixpkgs.nixlore.dev>
In-Reply-To: <8694@nixpkgs.nixlore.dev>
References: <8694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8694#issuecomment-119373990
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it a better idea to download those plugins from github? And add them to `vim-plugin-names` as `github:vim-scripts/wombat256.vim`? Because I personally don't like fetching from vim site.
I can change the behavior to load them from vim-scripts repo.
