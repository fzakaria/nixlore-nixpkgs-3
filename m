From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: restore ability to override python for modules
Date: Tue, 22 May 2018 12:44:31 +0000
Message-ID: <40920.c390976169@nixpkgs.nixlore.dev>
In-Reply-To: <40920@nixpkgs.nixlore.dev>
References: <40920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40920#issuecomment-390976169
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In neovim this is done by `python_host_prog` and `python3_host_prog` but I suppose this is not possible with vim. There might be user who don't want the python passed to during build time and instead use the python set by virtualenv/nix-shell. Is there a better way to distinguish the python version used by vim internally from the python executable in $PATH?
