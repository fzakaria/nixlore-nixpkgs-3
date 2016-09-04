From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Using the ZSH SHELL
Date: Sun, 04 Sep 2016 08:49:23 +0000
Message-ID: <13224.c244591138@nixpkgs.nixlore.dev>
In-Reply-To: <13224@nixpkgs.nixlore.dev>
References: <13224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13224#issuecomment-244591138
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This wiki page content is pretty thin.
IMHO, all of it says says is already in the option descriptions for `programs.zsh.enable`, `users.users.<name?>.shell` and `users.defaultUserShell`.

Maybe adding references to `users.users.<name?>.shell` and `users.defaultUserShell` to `programs.zsh.enable` could be useful for newcomers, eg:

> Whether to configure zsh as an interactive shell. To enable zsh for a particular user, use the `users.users.<name?>.shell` option for that user. To enable zsh system-wide use the `users.defaultUserShell` option.
