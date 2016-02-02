From: "ali-abrar" <ali-abrar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: add configuration option for XIM support
Date: Tue, 02 Feb 2016 22:49:46 +0000
Message-ID: <12772.c178872605@nixpkgs.nixlore.dev>
In-Reply-To: <12772@nixpkgs.nixlore.dev>
References: <12772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12772#issuecomment-178872605
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz As explained on [this page](http://www.drchip.org/astronaut/vim/vimfeat.html), "huge" is a configuration shortcut that selects a particular set of features, but not all of them. By default, "huge" does not include xim support. I left it disabled by default to conform with this pattern.
