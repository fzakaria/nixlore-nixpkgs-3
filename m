From: "jackTaw88" <jackTaw88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "git-gui" is not inside gitAndTools.gitFull package
Date: Wed, 06 Feb 2019 17:07:15 +0000
Message-ID: <55071.c461103767@nixpkgs.nixlore.dev>
In-Reply-To: <55071@nixpkgs.nixlore.dev>
References: <55071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55071#issuecomment-461103767
X-GitHub-Login: jackTaw88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning 

when I type:

> git gui

It prints:

```
git: 'gui' is not a git command. See 'git --help'.

The most similar commands are
	gc
	grep
	init
	pull
	push
```

I have the same package as yours:

>  nix-env -iA nixos.gitAndTools.gitFull (NixOS channel) 
version is: 2.19.2

Are you sure you did not type any other command?

"git --help" does not show any parameter to open any GUI.
