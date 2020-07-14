From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Tue, 14 Jul 2020 17:03:21 +0000
Message-ID: <54585.c658298333@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-658298333
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case the issue is solved by simply having `nvim-lsp` as an `opt` plugin. Since the rplugin generation uses a special config file that plugin is then not loaded since `:packadd` is never called. So it's all good for me actually :confetti_ball: 

And yes, the issue author seemed to be having a particularly terrible day.
