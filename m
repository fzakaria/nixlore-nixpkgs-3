From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-zsh-completions package and module support
Date: Thu, 26 Nov 2015 00:50:10 +0000
Message-ID: <11251.c159768538@nixpkgs.nixlore.dev>
In-Reply-To: <11251@nixpkgs.nixlore.dev>
References: <11251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11251#issuecomment-159768538
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, it works for me with `/share/zsh/functions` but I guess there's both that and `$ZSH_VERSION` path so we actually need four paths to add to `pathsToLink`. For `$ZSH_VERSION` -- what do you think of using `lib.getVersion zsh` to make this path static?
