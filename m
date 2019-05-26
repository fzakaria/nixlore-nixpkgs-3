From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coc: init at 19.02.2019
Date: Sun, 26 May 2019 08:30:30 +0000
Message-ID: <56091.c495980226@nixpkgs.nixlore.dev>
In-Reply-To: <56091@nixpkgs.nixlore.dev>
References: <56091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56091#issuecomment-495980226
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not as good as nix integration but seems like setting `let g:coc_global_extensions = ['coc-extension1', 'coc-extension2', 'coc-extension3', 'coc-extension4']` in the vimrc file will let coc.nvim autoinstall the extensions.
