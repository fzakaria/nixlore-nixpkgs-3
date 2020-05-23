From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oh-my-zsh prompt error
Date: Sat, 23 May 2020 12:57:38 +0000
Message-ID: <88088.c633048310@nixpkgs.nixlore.dev>
In-Reply-To: <88088@nixpkgs.nixlore.dev>
References: <88088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88088#issuecomment-633048310
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @NeQuissimus yes I'm still having this problem.
But I made a mistake, this doesn't happen on every prompt but only when starting the shell.

It looks like the whole `-q /nix/...` is considered one argument somewhere.
But I don't have `-q` anywhere in my config..
