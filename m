From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.vim-tmux-navigator: fix runtimepath
Date: Wed, 24 Apr 2019 15:38:37 +0000
Message-ID: <60165.c486295591@nixpkgs.nixlore.dev>
In-Reply-To: <60165@nixpkgs.nixlore.dev>
References: <60165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60165#issuecomment-486295591
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was always in place, I merely moved it to a variable so we can customize it through a plugin. I'm not sure why it's there either, but I assume that most plugins are formatted this way. Instead of removing it, please set the variable `rtpFilePath` as it's done in the [fzf-tmux-url](https://github.com/NixOS/nixpkgs/blob/d2370f515b553c9b4330cda4c121beed3fcd3f5b/pkgs/misc/tmux-plugins/default.nix#L106-L114) plugin.
