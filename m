From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add my .vimrc straight to config file?
Date: Fri, 22 Nov 2019 15:48:54 +0000
Message-ID: <26754.c557584676@nixpkgs.nixlore.dev>
In-Reply-To: <26754@nixpkgs.nixlore.dev>
References: <26754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26754#issuecomment-557584676
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think both home-manager and `pkgs.vim_configurable.customize` (or `pkgs.neovim.override`) are suitable for non-NixOS use too. E.g. I use `pkgs.neovim.override` on Ubuntu at $dayjob.
