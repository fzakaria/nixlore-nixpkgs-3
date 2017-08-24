From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-completion
Date: Thu, 24 Aug 2017 15:03:13 +0000
Message-ID: <21443.c324662247@nixpkgs.nixlore.dev>
In-Reply-To: <21443@nixpkgs.nixlore.dev>
References: <21443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21443#issuecomment-324662247
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we assume `$HOME/.cache` to be a valid place on each users' machine? I suppose not. Oh-my-zsh let the user decide where `ZSH_CACHE_DIR` points to. You can add this in your `.zshrc` instead to hardcode a path for each user of oh-my-zsh.
