From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable broken by missing `pname` attribute in vim-plugins
Date: Mon, 31 Dec 2018 09:36:29 +0000
Message-ID: <53112.c450625296@nixpkgs.nixlore.dev>
In-Reply-To: <53112@nixpkgs.nixlore.dev>
References: <53112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53112#issuecomment-450625296
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure this is the same bug. What is your vim/neovim setup @8573?

- do you use vim or neovim
- which plugins are installed with which plugin manager (vam/vim-plug/pathogen/vim packages)

It would be best to just post the `vim_configurable.configure` or `neovim.override` expression in your `configure.nix`.
