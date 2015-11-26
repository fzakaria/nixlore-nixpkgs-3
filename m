From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-zsh-completions package and module support
Date: Thu, 26 Nov 2015 00:44:57 +0000
Message-ID: <11251.c159767939@nixpkgs.nixlore.dev>
In-Reply-To: <11251@nixpkgs.nixlore.dev>
References: <11251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11251#issuecomment-159767939
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar thanks - it must have worked for me because my desktop environment links `/share`. The actual required path is `/share/zsh/$ZSH_VERSION/functions` so I'm guessing I should just link all of `/share/zsh` since I won't be able to use `$ZSH_VERSION` inside `pathsToLink` - is this correct?
