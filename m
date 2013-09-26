From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.YouCompleteMe: update to ee12530df0
Date: Thu, 26 Sep 2013 12:41:03 +0000
Message-ID: <1012.c25164114@nixpkgs.nixlore.dev>
In-Reply-To: <1012@nixpkgs.nixlore.dev>
References: <1012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1012#issuecomment-25164114
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It runs "git pull", exports the result as tar.bz2 and sets name,src,url. The it uploads the result to my server.
Thus its a faster way to do git checkouts (at least for me) because updates are incremental. I think mantaining some packages manually is the wrong way. So no, I'm not going to spend much time on this. If I get started I'll submit all vim plugins github.com/MarcWeber/vim-addon-manager-known-repositories knows about.

The code for the AUTO REGION update which also supports haskell and ruby packages to some extend can be found at https://github.com/MarcWeber/nix-repository-manager
