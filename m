From: "scolobb" <scolobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-zsh: Fix oh-my-zsh's loading of ~/.oh-my-zsh
Date: Sat, 08 Oct 2016 13:55:23 +0000
Message-ID: <19342.c252425813@nixpkgs.nixlore.dev>
In-Reply-To: <19342@nixpkgs.nixlore.dev>
References: <19342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19342#issuecomment-252425813
X-GitHub-Login: scolobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus, I have this in my `~/.zshrc`:

``` bash
ZSH=~/.nix-profile/share/oh-my-zsh/
```

It's not necessarily the latest version, but, since I don't usually do too obscure `nix-env` manipulations, it works well enough for me.
