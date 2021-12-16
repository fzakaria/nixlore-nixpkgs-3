From: "ominusliticus" <ominusliticus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-lsp: init at 2019-12-17
Date: Thu, 16 Dec 2021 22:51:55 +0000
Message-ID: <76109.c996254685@nixpkgs.nixlore.dev>
In-Reply-To: <76109@nixpkgs.nixlore.dev>
References: <76109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76109#issuecomment-996254685
X-GitHub-Login: ominusliticus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, 
I am not using nix. I simply installed neovim using apt.
I should also mention that I am on WSL2. 
The offending line for me is precisely line 34 in log.lua (`mkdir -p` command).
It is not clear to what the work around is.

I could remove neovim and clone neovim in a non readonly directory, but I am lazy and don't want to have to worry about making sure every future dev environment needs to have the path automatically set. So besides this suggestion, is there a solution?
